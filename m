From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] polaris: 0.14.3 -> 0.15.0
Date: Thu, 20 Mar 2025 23:31:14 +0000
Message-ID: <379645.c2741881228@nixpkgs.nixlore.dev>
In-Reply-To: <379645@nixpkgs.nixlore.dev>
References: <379645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379645#issuecomment-2741881228
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I had to apply this: [snip]

DynamicUser was not the culprit, it was `polaris-config.toml` which was read-only in the store.
Polaris does not try to write to it during normal startup which is the reason i initially did not catch it, but during a migration from old state to the new schema it tries to write the config file, prompting an OS error since the store is mounted read-only.

https://github.com/agersant/polaris/blob/5fe45aa059358677088bfaa4db90d16f3d09f37b/src/app.rs#L271

I went deep trying to get proper testing for this. I've yet however to test the new web ui since my instance is still migrating and rescanning the index for a couple of terabytes worth of music, blocking the async http server from starting up.
