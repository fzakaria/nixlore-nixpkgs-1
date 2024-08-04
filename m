From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 04 Aug 2024 09:53:59 +0000
Message-ID: <330708.r2217513395@nixpkgs.nixlore.dev>
In-Reply-To: <330708@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#pullrequestreview-2217513395
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package diff LGTM apart from a few smaller things.

The module though... It's a beast. I don't think it's reasonable to accept such a huge module.

1. Would it be possible to only pass a subset of options and have the application use the upstream default values on its own?
2. If that is possible, would it be possible to make this a RFC42-style `settings` option so that we don't have to declare any options ourselves?
3. In the docker image, the app takes a [few env vars to configure the most important things](https://sdk.collaboraonline.com/docs/installation/CODE_Docker_image.html). Perhaps we could limit the module to those (via RFC42-style env var option) and then give the user the ability to pass a plain config file text. This would significantly slim the module while still providing useful high-level options to the user.
