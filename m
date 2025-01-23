From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: document pulumi ecosystem/improve the reproducibility of setup
Date: Thu, 23 Jan 2025 14:13:38 +0000
Message-ID: <376137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376137
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulumi is kinda confusing to use as shown by:
- https://github.com/NixOS/nixpkgs/issues/218815 (not very convincing since it's my ticket :) )
- https://github.com/NixOS/nixpkgs/issues/351955#issuecomment-2565748773

Would be nice to document it in the nixpkgs manual.
I am also going to use this ticket to track  some things that could be improved. 
The probability I work on those is quite low as I have other priorities but I can help PRs get merged.

- [ ] One thing that irks me is this warning:
```
   warning: using pulumi-language-nodejs from $PATH at /nix/store/7lavmd8gw59fjwgallah1znk4kxsbvhn-pulumi-language-nodejs-3.122.0/bin/pulumi-language-nodejs
```
reported in https://github.com/pulumi/pulumi/issues/14525, the `pulumi.withPackages` wrapper defined in pkgs/by-name/pu/pulumi/package.nix should copy the executables rather than symlink them.
- [ ] install the language providers
- [ ] make it more declarative:
pulumi likes to fetch stuff from the net all the time, which slows down CI and makes devShells less reproducible. We could document or (optionnally) wrap the executable with those variables
PULUMI_DISABLE_AUTOMATIC_PLUGIN_ACQUISITION, PULUMI_HOME. At one point with a friend, we had various outcomes despite being in the same devShell because our plugin versions would differ. IIRC the plugin version is saved in the pulumi backend (e.g., if you have for instance PULUMI_BACKEND_URL pointing at an s3 bucket).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376137
