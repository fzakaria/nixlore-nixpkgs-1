From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Thu, 03 Jul 2025 18:04:08 +0000
Message-ID: <388463.c3033116558@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3033116558
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah no you're right, the user-specific directories created by Dovecot still have insufficient permissions

I am so confused

I patched pigeonhole to log the value of `mode` when creating the directory, and it logs `365` (which corresponds to `-wxrw-r-x` if I'm understanding `mode_t` correctly) yet the directory actually has `dr-xr-xr-x`
