From: "Hubro" <Hubro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why is linting a build error in writers.writePython3?
Date: Sat, 25 Nov 2023 08:22:27 +0000
Message-ID: <269811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269811
X-GitHub-Login: Hubro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding:

https://github.com/NixOS/nixpkgs/blob/d6b7e5493a77801571564df6358d0468265db3cd/pkgs/build-support/writers/default.nix#L277-L279

I'm writing a Python script as part of my light/dark mode automation, and I'm being blocked by a linter in the build process:
```nix
let
  # ...

  lightModeTime = "07:00:00";
  darkModeTime = "18:00:00";
  
  setModeScript = pkgs.writers.writePython3
    "set-light-dark-mode"
    { }
    ''
      import subprocess
      from datetime import datetime, time
  
      now = datetime.now().time()
      lightTime = time(*[int(x) for x in "${lightModeTime}".split(":")])
      darkTime = time(*[int(x) for x in "${darkModeTime}".split(":")])
      
      if lightTime <= now <= darkTime:
          mode = "light"
      else:
          mode = "dark"
  
      subprocess.check_call(
        ["${pkgs.darkman}/bin/darkman", "set", mode]
      )
    '';
in
  {
    # ...
  }
```
```
error: builder for '/nix/store/3w2g3nb6v66pbj1gqq47r2i6iis1yn82-set-light-dark-mode.drv' failed with exit code 1;
       last 3 log lines:
       > /nix/store/jjvqrzpz8cw6idalkjgc1s453y31bxd6-set-light-dark-mode:15:80: E501 line too long (88 > 79 characters)
       >   ["/nix/store/33xmywvs43fi15jpas6ifrzkbd45gb5y-darkman-1.5.4/bin/darkman", "set", mode]
       >
```
It seems like a bad idea to enforce linting on scripts that could contain evaluated Nix expression or otherwise be generated, especially when it's not possible to disable it. I feel like `check` should probably be used to ensure that the final script is syntactically correct, not enforce code style.

Granted I'm not great at Nix, but I don't see any way to circumvent this check other than copying the entire writer function into my own script and deleting the `check` attribute.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269811
