From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: set PAPERLESS_SECRET_KEY
Date: Thu, 19 Oct 2023 17:35:30 +0000
Message-ID: <261867.c1771431856@nixpkgs.nixlore.dev>
In-Reply-To: <261867@nixpkgs.nixlore.dev>
References: <261867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261867#issuecomment-1771431856
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I initially forgot to account for file permissions. It now sets the umask in a way that the secret file should be created with read permissions for the paperless user and nothing else.

> I think it would be good to let the user be able to set this. It would make it easier to migrate the service between machines in case they are storing their secrets in something like sops-nix. In case it's unset we generate one?

@mweinelt specifically objected to that in the related issue and I am inclined to agree with that. This secret key is only used for the django session parts and can be changed with the only caveat that existing things signed with it get invalidated, that is users get logged out.

I feel like treating it as just a part of the service state is a good approach. Migrating between machines would probably include copying this state anyway.
