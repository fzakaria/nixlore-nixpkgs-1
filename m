From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ProtonMail Bridge 3.14 fails to start on Nixos unstable with Qt 6.8
Date: Mon, 21 Oct 2024 16:54:15 +0000
Message-ID: <350165.c2427234771@nixpkgs.nixlore.dev>
In-Reply-To: <350165@nixpkgs.nixlore.dev>
References: <350165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350165#issuecomment-2427234771
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further investigation on the cli-based workaround, posting this to save time to anybody trying this very same route, I am stuck with `protonmail-bridge --cli` saving the vault key with different metadata from what `protonmail-bridge --noninteractive` apparently expects, so whenever a custom-made user service unit fires up the noninteractive process, it can't decrypt its vault and declares it corrupted, thus wiping it and starting with no account configured. Same system as above, gnome-keyring configured and detected by protonmail-bridge at launch. Seahorse can't edit those fields (so I can't start it as cli-interactive, log in, sync, shut down, edit the entry, start as non-interactive service).

This is `--cli`:
![Screenshot from 2024-10-21 17-49-55](https://github.com/user-attachments/assets/037f2006-07fe-4eff-ab97-823fc8b347af)

...and this is what `--noninteractive` expects, does not find, and creates for the new vault:
![Screenshot from 2024-10-21 17-50-08](https://github.com/user-attachments/assets/d6f44692-33ef-4f4d-9ca1-24a6cecc7c8c)
