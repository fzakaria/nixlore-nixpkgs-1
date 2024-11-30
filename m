From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redlib: 0.35.1-unstable-2024-11-01 -> 0.35.1-unstable-2024-11-22
Date: Sat, 30 Nov 2024 08:56:29 +0000
Message-ID: <358226.c2508892405@nixpkgs.nixlore.dev>
In-Reply-To: <358226@nixpkgs.nixlore.dev>
References: <358226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358226#issuecomment-2508892405
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj `redlib` seems to always try to get a [oauth token](https://github.com/redlib-org/redlib/blob/9f6b08cbb2d0f43644a34f5d0210ac32b9add30c/src/client.rs#L38), which requires sending a [request to `reddit.com`](https://github.com/redlib-org/redlib/blob/9f6b08cbb2d0f43644a34f5d0210ac32b9add30c/src/oauth.rs#L98). 

We _could_ try to mock the `reddit.com` host in the test, but this seems rather hacky. Asking upstream, if this auto-connect could be made conditional, would be the other option, but I'm not so sure they would accept something like that, because running `redlib` offline is probably not a supported configuration. 

@Guanran928 as you've reworked the `redlib` module, do you have an idea on how to avoid this test issue?
