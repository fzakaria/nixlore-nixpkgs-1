From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: skip scrub if one is in progress
Date: Wed, 18 Dec 2024 14:21:31 +0000
Message-ID: <362131.c2551447278@nixpkgs.nixlore.dev>
In-Reply-To: <362131@nixpkgs.nixlore.dev>
References: <362131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362131#issuecomment-2551447278
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking if something can be done and then doing the thing is prone to race-conditions. Instead of first checking if a scrub is not running and then starting the scrub, is it instead possible to try to start the scrub and if that fails to analyze the error message to determine if it failed due to a scrub already running?
