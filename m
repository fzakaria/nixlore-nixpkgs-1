From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Sun, 07 Jul 2024 22:18:41 +0000
Message-ID: <299309.c2212595028@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2212595028
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if my explanation was not clear, but in your config, you are setting the `log.file_path` to a file in the `/var/lib/authelia` directory whereas the systemd service uses `/var/lib/authelia-<name>` (which in your case would be `authelia-main`).

Try setting `log.file_path` to `/var/lib/authelia-${autheliaInstance}/authelia.log`.

If for some reason you still want/need to use the `/var/lib/authelia` directory, you will probably need to change the service's systemd settings to allow read-write access to it.
