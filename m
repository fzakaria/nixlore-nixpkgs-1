From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: properly update all environment variables for session
Date: Wed, 14 Jan 2026 14:45:12 +0000
Message-ID: <419493.c3749901591@nixpkgs.nixlore.dev>
In-Reply-To: <419493@nixpkgs.nixlore.dev>
References: <419493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-3749901591
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To note is that once that gets merged, `SSH_AUTH_SOCK` will get an incorrect value assigned to it. I have no idea what `gnome-keyring` Pop!_OS ships but because of the version that they ship, `SSH_AUTH_SOCK` is set to `$XDG_RUNTIME_DIR/keyring/ssh` but since we moved to `gcr`, for us, it is `$XDG_RUNTIME_DIR/gcr/ssh`. We can easily patch this out. Putting it out there so someone can bonk my head if I forget it.
