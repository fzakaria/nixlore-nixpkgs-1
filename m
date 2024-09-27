From: "Booklordofthedings" <Booklordofthedings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Beef
Date: Fri, 27 Sep 2024 08:48:04 +0000
Message-ID: <344087.c2378774752@nixpkgs.nixlore.dev>
In-Reply-To: <344087@nixpkgs.nixlore.dev>
References: <344087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344087#issuecomment-2378774752
X-GitHub-Login: Booklordofthedings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
src = fetchFromGitHub {
    owner = "beefytech";
    repo = "beef";
    rev = "475e82e1c3d223c323b3bca9479c68d5e1489ee0";
    sha256 = "sha256-Mjg20kteE4gr3yPk1MdqDtWX6AfrPZ/igPKltdX/fLg=";
  };

  nativeBuildInputs = [ cmake llvm_18 libffi gcc];

  configurePhase = ''
    substituteInPlace BeefBoot/BootApp.cpp --replace-fail "/usr/bin/c++" " ${gcc}/bin/c++"
    substituteInPlace IDE/src/BuildContext.bf --replace-fail "/usr/bin/c++" " ${gcc}/bin/c++"
    substituteInPlace IDEHelper/Tests/BeefProj.toml --replace-fail "/usr/bin/c++" " ${gcc}/bin/c++"
    bash bin/build.sh
    '';
```

I have gotten this far but i have a problem with execv/execve
```
 if (env != NULL)
            result = execve(targetPath.c_str(), (char* const*)&argvArr[0], (char* const*)&envArr[0]);
        else
            result = execv(targetPath.c_str(), (char* const*)&argvArr[0]);

        BFP_ERRPRINTF("Couldn't execute %s\n", targetPath.c_str());
```

It does call the correct path but still fails, how would I make that work ?
