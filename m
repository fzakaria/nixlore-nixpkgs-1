From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrome-remote-desktop: init at 120.0.6099.24
Date: Mon, 29 Apr 2024 21:16:53 +0000
Message-ID: <283285.rc1583790638@nixpkgs.nixlore.dev>
In-Reply-To: <283285.patch.89d07dc481b4@nixpkgs.nixlore.dev>
References: <283285@nixpkgs.nixlore.dev> <283285.patch.89d07dc481b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283285#discussion_r1583790638
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chrome-remote-desktop/package.nix b/pkgs/by-name/ch/chrome-remote-desktop/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +      --replace /opt/google/chrome-remote-desktop/chrome-remote-desktop '${placeholder "out"}/bin/chrome-remote-desktop'
> +
> +    substituteInPlace $out/etc/opt/chrome/native-messaging-hosts/com.google.chrome.remote_desktop.json \
> +      --replace ${replacePrefix}/native-messaging-host $out/${replacePrefix}/native-messaging-host \
> +      --replace ${replacePrefix}/remote-assistance-host $out/${replacePrefix}/remote-assistance-host
> +
> +    substituteInPlace $out/${replacePrefix}/chrome-remote-desktop \
> +      --replace /usr/bin/python3 ${python3.withPackages (ps: with ps; [ psutil pyxdg packaging ])}/bin/python3 \

it could be in the `let-in` above, like
```suggestion
      --replace /usr/bin/python3 ${lib.getBin pythonEnv}/bin/python3 \
```
