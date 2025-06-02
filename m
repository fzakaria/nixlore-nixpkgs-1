From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: include legacy vcl header file
Date: Mon, 02 Jun 2025 11:39:57 +0000
Message-ID: <410844.c2930217589@nixpkgs.nixlore.dev>
In-Reply-To: <410844@nixpkgs.nixlore.dev>
References: <410844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410844#issuecomment-2930217589
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @qbisi !

`OTBStatistics` depends on -> `OTBStreaming`, `OTBMosiac`  [c.f](https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/Modules/Core/Statistics/otb-module.cmake?ref_type=heads#L36) 

 However, the tests for:
`OTBStreaming` depends on -> `OTBStatistic`  [c.f](https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/Modules/Core/Streaming/otb-module.cmake?ref_type=heads#L37).

Not sure how these are handled during parallel build but seems like a cyclic dependency to me. I assume this is also one of the probable issue apart from what you have mentioned.

Thanks for fixing the issue as I cannot reproduce it.
