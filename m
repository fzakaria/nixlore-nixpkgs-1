From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mautrix-discord: init
Date: Wed, 06 Mar 2024 06:18:50 +0000
Message-ID: <284421.c1980162485@nixpkgs.nixlore.dev>
In-Reply-To: <284421@nixpkgs.nixlore.dev>
References: <284421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284421#issuecomment-1980162485
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I have a few notes, 

1. It seems that there is mkIf cfg.enable twice in the code, that looks unnecessary to me.

2. Notice for example the mautrix whatsapp bridge service copies the config first to data dir via envsubst. This allows to pass in secrets via the environment file. That can be useful for the login shared secrets etc. Also thanks to it being before registration generation you can pass something else to the config for generation of registration. The way its in this service it looks like this won't be possible.

3. Also, would it make sense to make the dataDir configurable?
