From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuration options for systemd-homed
Date: Sun, 10 Aug 2025 05:32:32 +0000
Message-ID: <301337.c3172383378@nixpkgs.nixlore.dev>
In-Reply-To: <301337@nixpkgs.nixlore.dev>
References: <301337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301337#issuecomment-3172383378
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote an initial PR to add a few simple module options for `homed.conf(5)` and SSH integration for userdb and homed: #432439. I think it would be useful to also have some kind of declarative configuration for home areas, e.g. `users.users.<username>` but for homed, but I'm not sure how possible it is given how homed users require the user's password in plaintext for modification or even mounting the home directory, and are practically opaque from NixOS point of view. Maybe it's possible to achieve configuration of user records using userdb drop-in files, this would allow some basic customization of user records for homed users, but it would require knowing the username and UID upfront, and I'm not sure whether userdb supports overriding homed records with drop-in files (it doesn't support overriding passwd/shadow records with drop-ins).
