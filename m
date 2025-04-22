From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpinyin: replace db with kyotocabinet for reproducibility
Date: Tue, 22 Apr 2025 10:22:06 +0000
Message-ID: <398909.c2820868224@nixpkgs.nixlore.dev>
In-Reply-To: <398909@nixpkgs.nixlore.dev>
References: <398909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398909#issuecomment-2820868224
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems our options are:

* Accept fact that upgrading loses the users' statistics and saved words (painful)
* Introduce a feature that migrates the users' db when upgrading (seems difficult)
* Adapt libpinyin so that it can support BDB and KyotoCabinet side-by-side, reading the builting databases with KyotoCabinet but the users' databases with BDB if they're in that format (seems difficult)
* Adapt libpinyin so that it 'moves aside' the users' old database when the format mismatches instead of deleting it, and package https://pwu.fedorapeople.org/bdbtokyotodb/ for users to use manually. (this might be a feasible middle ground?)
