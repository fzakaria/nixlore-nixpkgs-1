From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Fri, 28 Jun 2024 16:34:09 +0000
Message-ID: <299309.c2197282225@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2197282225
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas I removed the assertion because as you said, we won't validate all the options.

Another thing that I thought is about the default value of the `server.address` setting:
- Defining a default value in the module will break the config of those that are defining `host`, `port` or `path`
- But most NixOS modules define a default value for the host+port/address ; and when the deprecated settings will be outright removed, the config will stop to work in any case
