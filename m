From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verso: init at 0-unstable-2025-06-15
Date: Mon, 07 Jul 2025 11:25:07 +0000
Message-ID: <418476.c3044583462@nixpkgs.nixlore.dev>
In-Reply-To: <418476@nixpkgs.nixlore.dev>
References: <418476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418476#issuecomment-3044583462
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to work from no dependencies up to the fewest possible dependencies instead of starting out with crazy amounts of it taken from upstream's `shell.nix`.
This was better since getting a build error is much faster than completing an entire build.

---

Something pretty funny I found was in the upstream flatpak build instructions:
```yaml
# net crate need rippy.png
- mkdir -p ${CARGO_HOME}/resources
- cp ./resources/rippy.png ${CARGO_HOME}/resources/
```

Flatpak also uses `cargo vendor` (or rather, their own implementation of it), so it looks like they also had to work around the `rippy.png` location issues.

---

Also, regarding the `sway` issues, I also tried with `i3` (shared config with sway) and the window sizing was seemingly broken there as well.

---

To be more exact, seems like the initial size of the window, let's say 800x600 (idk), is the largest rectangle the application can paint onto. If the window is bigger, it's cut off, if it's smaller, it's fine.

(For the record, I'm on NixOS and I use the proprietary NVIDIA drivers)
