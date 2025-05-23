From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vector: serviceConfig.LoadCredential support
Date: Fri, 23 May 2025 20:17:09 +0000
Message-ID: <377889.c2905721741@nixpkgs.nixlore.dev>
In-Reply-To: <377889@nixpkgs.nixlore.dev>
References: <377889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377889#issuecomment-2905721741
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to modify the vector systemd service in your config directly, without needing modifications to the vector service options. Something similar to this untested suggestion:

```nix
systemd.services.vector.serviceConfig.LoadCredential = "foobar:/etc/myfoobarcredential.txt";

services.vector.settings.secret.credentials.path = "\${CREDENTIALS_DIRECTORY}/foobar";
```
