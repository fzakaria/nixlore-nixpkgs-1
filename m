From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: 2.2.8 -> 3.0.1
Date: Wed, 09 Jul 2025 07:18:04 +0000
Message-ID: <422276.c3051459129@nixpkgs.nixlore.dev>
In-Reply-To: <422276@nixpkgs.nixlore.dev>
References: <422276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422276#issuecomment-3051459129
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh boy, unraveling the chain of events here took a while:
- [@vue/language-server depends on @vue/language-service](https://github.com/vuejs/language-tools/blob/32f91d4fe712a042bed7d6f9aa1e41badf8db0c4/packages/language-server/package.json#L21)
- [@vue/language-service depends on volar-service-emmet](https://github.com/vuejs/language-tools/blob/32f91d4fe712a042bed7d6f9aa1e41badf8db0c4/packages/language-service/package.json#L25)
- [volar-services-emmet depends on @emmetio/css-parser](https://github.com/volarjs/services/blob/master/packages/emmet/package.json#L27) which points to the [github repo ramya-rao-a/css-parser](https://github.com/ramya-rao-a/css-parser)
- the [github repo ramya-rao-a/css-parser](https://github.com/ramya-rao-a/css-parser) is exactly one commit ahead of [@emmetio/css-parser](https://github.com/emmetio/css-parser)
- this change of being one commit ahead is an [open PR in @emmetio/css-parser for 8 years](https://github.com/emmetio/css-parser/pull/1)

It seems highly unlikely that the MR will be merged anytime soon. I'll go and think about how we proceed with this :rofl:.
