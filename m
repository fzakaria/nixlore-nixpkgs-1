From: "tomasmark79" <tomasmark79@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arduino-ide: program not starting
Date: Mon, 18 May 2026 19:16:31 +0000
Message-ID: <421018.c4481110213@nixpkgs.nixlore.dev>
In-Reply-To: <421018@nixpkgs.nixlore.dev>
References: <421018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421018#issuecomment-4481110213
X-GitHub-Login: tomasmark79
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this will work:

```
    # Arduino
    (pkgs.symlinkJoin {
      name = "arduino-ide";
      paths = [ pkgs.arduino-ide ];
      buildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/arduino-ide --add-flags "--no-sandbox"
      '';
    })
```
