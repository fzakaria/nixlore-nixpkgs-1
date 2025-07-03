From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Midisnoop
Date: Thu, 03 Jul 2025 06:45:46 +0000
Message-ID: <421914.rc2181989077@nixpkgs.nixlore.dev>
In-Reply-To: <421914.patch.eebcaa95be02@nixpkgs.nixlore.dev>
References: <421914@nixpkgs.nixlore.dev> <421914.patch.eebcaa95be02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421914#discussion_r2181989077
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midisnoop/default.nix b/pkgs/applications/audio/midisnoop/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    sed -i "1s|.*|#!${pkgs.python3}/bin/python3|" install/build-desktop-file
> +  '';
> +
> +  buildInputs = with pkgs; [
> +    libsForQt5.full
> +    rtmidi
> +    python313
> +  ];

```suggestion
  buildInputs = [
    libsForQt5.full
    rtmidi
  ];
```
1. Just set python3 if you don't need a specific version. 
2. What is `libsForQt5.full` for? Add specific libraries only, don't bring in the entire scope.
3. Also python doesn't belong in buildInputs, if you need it to execute scripts
