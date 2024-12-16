From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: ignore beta versions in updateScript
Date: Mon, 16 Dec 2024 14:23:54 +0000
Message-ID: <365538.c2545764585@nixpkgs.nixlore.dev>
In-Reply-To: <365538@nixpkgs.nixlore.dev>
References: <365538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365538#issuecomment-2545764585
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look at how the expression is used in the script. It is a substring match, not a full-version match. And if it were a full-version match, you would need `.*` before the BETA too. 

What is worse, it is a parameter to `grep` passed in a way where `-` at the beginning may cause grep to misinterpret it as a bunch of flags.
