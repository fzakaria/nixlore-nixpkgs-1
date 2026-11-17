From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: Address huge size of nixpkgs repo & `.git/` & how to offset that
Date: Tue, 17 Nov 2026 11:38:47 +0000
Message-ID: <423262.c6946966336@nixpkgs.nixlore.dev>
In-Reply-To: <423262@nixpkgs.nixlore.dev>
References: <423262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423262#issuecomment-6946966336
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may use shallow clone to fetch only a range of commits, taking the linux kernel repo for stable releases https://github.com/gregkh/linux/compare/v7.3.4...v7.3.5 as a example:

1. ```sh
   git clone https://github.com/gregkh/linux --depth 1 --single-branch --branch v7.3.5
   ```
   `git log --oneline` shows only the commit with ref `tags/v7.3.5`:
   ```
   988117cc1 (grafted, HEAD, tag: v7.3.5) Linux 7.3.5
   ```

2. ```sh
   git fetch --depth 1 --no-tags origin tag v7.3.4
   ```
   `git log --oneline --all` shows two tagged commits, without `--all` there's still only have one `tags/v7.3.5`
   ```
   988117cc1 (grafted, HEAD, tag: v7.3.5) Linux 7.3.5
   7595a62d4 (grafted, tag: v7.3.4) Linux 7.3.4
   ```

3. ```sh
   git fetch origin --shallow-exclude v7.3.4
   ```
   `git log --oneline` shows all commits between `tags/v7.3.5` and the direct descendant(s) https://github.com/gregkh/linux/commit/deb8b87c027db150de626a5808f648b1e52d90a1 of `tags/v7.3.4` but not including `tags/v7.3.4` itself
   ```
   988117cc1 (HEAD, tag: v7.3.5) Linux 7.3.5
   c80609763 assoc_array: keep gc's cleanup out of the live tree on allocation failure
   [...]
   c6f3af847 Bluetooth: L2CAP: Reject signalling responses in invalid states
   deb8b87c0 (grafted) cxl/features: Ensure that count is set before access to ent[] __counted_by()
   ```
   git think ref `tags/v7.3.4` is not a direct ancestor of deb8b87c027db150de626a5808f648b1e52d90a1: https://stackoverflow.com/a/13526591/12576620
   ```sh
   git merge-base --is-ancestor tags/v7.3.4 deb8b87c0
   echo $? # 1
   ```
   as both of them are "grafted" commit: https://stackoverflow.com/a/27299133/12576620 https://stackoverflow.com/a/49737655/12576620

4. ```sh
   git repack -d
   ```
   optional to prevent https://stackoverflow.com/a/63879454/12576620

5. ```sh
   git fetch origin --deepen 1
   ```
   `git log --oneline deb8b87c027db150de626a5808f648b1e52d90a1` shows all commits between two tagged commits: https://stackoverflow.com/a/58082274/12576620 with an extra direct ancestor(s) https://github.com/gregkh/linux/commit/e7ba61734d6ad6adfd5bf617052e590743211669 of `tags/v7.3.4` before it
   ```
   deb8b87c0 cxl/features: Ensure that count is set before access to ent[] __counted_by()
   7595a62d4 (tag: v7.3.4) Linux 7.3.4
   e7ba61734 (grafted) xen-netback: Zero out sring pointers on unmap
   ```
   git now admit ref `tags/v7.3.4` is a direct ancestor of deb8b87c027db150de626a5808f648b1e52d90a1:
   ```sh
   git merge-base --is-ancestor tags/v7.3.4 deb8b87c0
   echo $? # 0
   ```
   since both commit are not "grafted" at the time, but the e7ba61734d6ad6adfd5bf617052e590743211669 fetched by `--deepen 1` is a new "grafted" one by now.

On nixpkgs it's useful when you want to speed up the `git blame` on some frequently changed file like [`pkgs/top-level/all-packages.nix`](https://github.com/NixOS/nixpkgs/blame/nixos-26.05/pkgs/top-level/all-packages.nix) (this GitHub blaming link would timed out, running `git log --oneline pkgs/top-level/all-packages.nix | wc -l` on 4e03afeea56fd9fd86ced423880fe261f564f593 gives 77435 commits changed this file!) only for commits between two release branch like `nixos-unstable` and `nixos-26.05` as you don't have to blaming it before `nixos-26.05` branch off for some reason.
