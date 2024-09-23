From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] OpenSSL maintenance 2024/09
Date: Mon, 23 Sep 2024 11:25:07 +0000
Message-ID: <339614.c2367930730@nixpkgs.nixlore.dev>
In-Reply-To: <339614@nixpkgs.nixlore.dev>
References: <339614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339614#issuecomment-2367930730
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi I looked into this, but have not found the root cause yet. In this error message, somehow the dev-Output got used to provide the lib folder. While it technically contains a lib folder, only the pkg-config and cmake-Files are there. The "useful" lib folder is in the out-Output. I don't see that anything changed between 3.0.x and 3.3.x in the output structure. OpenSSL 3.0.x also places a lib folder in both the out and dev derivation.
