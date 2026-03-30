From: "rupel190" <rupel190@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasticity: changing units from meters does not work
Date: Mon, 30 Mar 2026 11:26:19 +0000
Message-ID: <403992.c4154288070@nixpkgs.nixlore.dev>
In-Reply-To: <403992@nixpkgs.nixlore.dev>
References: <403992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403992#issuecomment-4154288070
X-GitHub-Login: rupel190
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**There's two more options here. Plasticity can fix it, or someone creates a nixpkgs wrapper that auto-fixes the permissions.**
I will file a bug report with them. If it's somehow unsuccessful the wrapper will be the next-best option.


---

For context on what Plasticity needs to do:

Despite their repo being stale I have found the place to change:
https://github.com/nkallen/plasticity/blob/master/src/startup/ConfigFiles.ts

The issue is that in nixOS applications are stored in nix/store which as opposed to "standard" linux distributions have 444 instead of 644 permissions.
On first launch then Plasticity sees `~/.plasticity` doesn't exist and copies it over from the application path. fse.copySync does retain the 444 permissions of the the nix store. So after the folder is dropped the permissions need to be updated to 644 explicitly.

Which would look like this in their codebase: 

```
  static create() {
      if (!fs.existsSync(this.homePath)) {
          fse.copySync(path.join(__dirname, 'dot-plasticity'), this.homePath);
      }
  }
```

becomes:

```static create() {
      if (!fs.existsSync(this.homePath)) {
          fse.copySync(path.join(__dirname, 'dot-plasticity'), this.homePath);
          for (const f of fs.readdirSync(this.homePath)) {
              fs.chmodSync(path.join(this.homePath, f), 0o644);
          }
      }
  }
```
