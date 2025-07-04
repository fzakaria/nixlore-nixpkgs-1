From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightning-terminal: fixed building frontend and embedding it into backend
Date: Fri, 04 Jul 2025 00:37:25 +0000
Message-ID: <418337.rc2183983538@nixpkgs.nixlore.dev>
In-Reply-To: <418337.patch.0a419572969e@nixpkgs.nixlore.dev>
References: <418337@nixpkgs.nixlore.dev> <418337.patch.0a419572969e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418337#discussion_r2183983538
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -75,24 +92,46 @@ buildGoModule rec {
>      versionCheckHook
>    ];

Test the embedding of `lightning-app` into the final `litd` executable:
```suggestion
  passthru.tests.litd-app = testers.runCommand {
    name = "test-litd-app";
    nativeBuildInputs = [
      curl
      lightning-terminal
    ];
    script = ''
      litd \
        --uipassword=12345678 \
        --insecure-httplisten=127.0.0.1:8080 \
        --httpslisten= &
      sleep 2
      GETindexHTTPCode=$(curl -o /dev/null -w "%{http_code}" -Lvs 127.0.0.1:8080/index.html)
      if [ "$GETindexHTTPCode" = 200 ]; then
        touch $out
      fi
    '';
  };

```
