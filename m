From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruffle_desktop doesn't properly get current time due to "deterministic" build feature
Date: Fri, 02 Feb 2024 20:02:07 +0000
Message-ID: <285887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285887
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ruffle desktop currently provides a dummy time (2001-02-03 04:05:06) when a Flash application requests the time.  

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download any flash application that uses the current time (e.g., a simple clock app: `wget http://www.matsclock.com/matsclock.swf`)
2. Run the flash application: `ruffle_desktop matsclock.swf`
3. Note that it shows a constant 4:05:06, rather than the current time.

### Expected behavior
The application should show the current time.

### Additional context
The Ruffle Discord gave me some help here: the problem is that the "deterministic" feature is being set.  This is used by Ruffle for testing and other features where they want deterministic output.  (So this very reasonably stubs in a fake time rather than using the current time).

Unfortunately, the way Cargo works, features are combined across all packages being built and applied to all of them; in particular, since the exporter uses the deterministic flag and is also being built, that flag gets pushed through the whole build, including ruffle_desktop.

I fixed this by simply changing the cargoBuildFlags to `--package=ruffle_desktop` rather than `--workspace`; this builds only the desktop player.  However, this would be a regression since we currently build all the packages in the workspace.  AFAICT, if we wanted to build the multiple packages, we'd have to do multiple builds.  I'm not sure how easy that is; I haven't worked much with Rust in Nix.

An alternative would be to patch out the deterministic flag in the various Cargo.toml's; however, I don't know what the impact would be on the other packages of not using that flag.

So I know a couple possible fixes here, but am not sure about the best way.  If someone else has some insight, I'd be happy to put together a PR, but wanted to get some feedback first.

### Notify maintainers

@jchv
@GovanifY 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 24.05 (Uakari), 24.05pre567746.317484b1ead8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285887
