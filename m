From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] strongswan: 5.9.14 -> 6.0.2
Date: Fri, 03 Jan 2025 10:04:27 +0000
Message-ID: <362302.c2568976919@nixpkgs.nixlore.dev>
In-Reply-To: <362302@nixpkgs.nixlore.dev>
References: <362302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362302#issuecomment-2568976919
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao at first glance, LGTM. But I have two suggestions:

1. Rename the current strongswan package to strongswan_5 or strongswan_5_9 and make "strongswan" a meta-package pointing to v5.9 (for now).
2. Parameterize the existing NixOS test for strongswan-swanctl to run tests for both 5.9 and 6.0

re 2) I tried manually hacking the current test-case to use strongswan_6 and it passes. So I believe it's just a matter of making actual support for package arg in the test.
