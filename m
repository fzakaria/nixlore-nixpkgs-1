From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rospkg: init at 1.6.0
Date: Mon, 28 Apr 2025 17:07:11 +0000
Message-ID: <401730.rc2064115634@nixpkgs.nixlore.dev>
In-Reply-To: <401730.rc2063970148@nixpkgs.nixlore.dev>
References: <401730@nixpkgs.nixlore.dev> <401730.rc2063970148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401730#discussion_r2064115634
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rospkg/default.nix b/pkgs/development/python-modules/rospkg/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = {
> +    description = "ROS package library for Python";
> +    homepage = "http://wiki.ros.org/rospkg";
> +    changelog = "https://github.com/ros-infrastructure/rospkg/blob/${version}/CHANGELOG.rst";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ guelakais ];
> +  };

I do not believe that it is expedient to continue to regard this package as an executable programme. That might have made sense in the ros1 era. Not any more.
```sh
error: builder for '/nix/store/b3x9wd9nc0ldiydb5gmccsx69aya0069-python3.13-rospkg-1.6.0.drv' failed with exit code 2;
       last 25 log lines:
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for rospkg-1.6.0-py3-none-any.whl
       > Finished executing pythonRuntimeDepsCheck
       > Running phase: installPhase
       > Executing pypaInstallPhase
       > Successfully installed rospkg-1.6.0-py3-none-any.whl
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/kafpbzjplnwjd0s52j8va571qw38iy4y-python3.13-rospkg-1.6.0
       > checking for references to /build/ in /nix/store/kafpbzjplnwjd0s52j8va571qw38iy4y-python3.13-rospkg-1.6.0...
       > patching script interpreter paths in /nix/store/kafpbzjplnwjd0s52j8va571qw38iy4y-python3.13-rospkg-1.6.0
       > stripping (with command strip and flags -S -p) in  /nix/store/kafpbzjplnwjd0s52j8va571qw38iy4y-python3.13-rospkg-1.6.0/lib /nix/store/kafpbzjplnwjd0s52j8va571qw38iy4y-python3.13-rospkg-1.6.0/bin
       > shrinking RPATHs of ELF executables and libraries in /nix/store/7429z5y7fr0w3f7w1c0nd8aigbppphsc-python3.13-rospkg-1.6.0-dist
       > checking for references to /build/ in /nix/store/7429z5y7fr0w3f7w1c0nd8aigbppphsc-python3.13-rospkg-1.6.0-dist...
       > patching script interpreter paths in /nix/store/7429z5y7fr0w3f7w1c0nd8aigbppphsc-python3.13-rospkg-1.6.0-dist
       > Rewriting #!/nix/store/xhq29h77qh5rhiwgcbirq1vy8j432qpr-python3-3.13.2/bin/python3.13 to #!/nix/store/xhq29h77qh5rhiwgcbirq1vy8j432qpr-python3-3.13.2
       > wrapping `/nix/store/kafpbzjplnwjd0s52j8va571qw38iy4y-python3.13-rospkg-1.6.0/bin/rosversion'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > versionCheckHook: /nix/store/kafpbzjplnwjd0s52j8va571qw38iy4y-python3.13-rospkg-1.6.0/bin/rospkg was not found, or is not an executable
       For full logs, run:
         nix log /nix/store/b3x9wd9nc0ldiydb5gmccsx69aya0069-python3.13-rospkg-1.6.0.drv
```
