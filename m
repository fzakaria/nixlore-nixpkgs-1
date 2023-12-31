From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: add adminPasswordFile option
Date: Sun, 31 Dec 2023 16:31:19 +0000
Message-ID: <273371.c1872989191@nixpkgs.nixlore.dev>
In-Reply-To: <273371@nixpkgs.nixlore.dev>
References: <273371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273371#issuecomment-1872989191
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to use systemd's [LoadCredential](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#Credentials), which is already used for secrets in the config file, also to read the admin password from file. The already existing [initialAdminPassword](https://search.nixos.org/options?channel=23.11&show=services.keycloak.initialAdminPassword&from=0&size=50&sort=relevance&type=packages&query=services.keycloak) option continues to work as before. Please let me know if there is anything else I can do to get this merged, I think it's a great benefit not having to set an initial password via Nix and change it in the admin panel afterwards.
