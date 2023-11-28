From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Avoid some list allocations in check-meta when checking licenses
Date: Tue, 28 Nov 2023 12:07:10 +0000
Message-ID: <269782.c1829712069@nixpkgs.nixlore.dev>
In-Reply-To: <269782@nixpkgs.nixlore.dev>
References: <269782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269782#issuecomment-1829712069
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, okay. Alternatively, could the singleton handling logic be pushed down into the lib functions like `any` and `all`? As in, to make them work with a single item instead of a list, so that all `toList` calls on the call site may be omitted, but also without having to manually unwrap the logic at call site. (I do think this change makes the code worse, but I'd accept it for the performance benefits if there is no better solution)
