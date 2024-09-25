From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] odoo: fix tests and update
Date: Wed, 25 Sep 2024 07:45:02 +0000
Message-ID: <344173.c2373312010@nixpkgs.nixlore.dev>
In-Reply-To: <344173@nixpkgs.nixlore.dev>
References: <344173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344173#issuecomment-2373312010
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

odoo requires 310.furl, 310.aiohttp, 310.websockets

|  | broken in master |
| --- | --- |
| furl | 39, 310, 313 |
| aiohttp | 39 (unsupported), 310, 311, 313 |
| websockets | 39, 310 (staging) |

in master (this pr's commits)
|  | broken |
| --- | --- |
| furl |  |
| aiohttp | 39 (unsupported), 313 |
| websockets | 310 (staging) |

flake8, pyflakes are broken for pypy and 313 so I will make a separate pr.
