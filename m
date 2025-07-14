From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/path: properly handle /. in hasStorePathPrefix
Date: Mon, 14 Jul 2025 08:23:03 +0000
Message-ID: <389497.c3068361063@nixpkgs.nixlore.dev>
In-Reply-To: <389497@nixpkgs.nixlore.dev>
References: <389497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389497#issuecomment-3068361063
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I feel GitHub should have recognized that this was already merged in
> 
>     * [lib/types: check paths in pathWith with hasStorePathPrefix #387304](https://github.com/NixOS/nixpkgs/pull/387304)
>       
>       * [bf790d1](https://github.com/NixOS/nixpkgs/commit/bf790d1a7fffcfd5c6a92711179d644119128a61)
> 
> 
> Don't worry about it :)

#387304 does unfortunately not contain the `components != [ ]` check this PR adds, which leads to `lib.hasStorePathPrefix /.` throwing an error instead of returning `false`.

I hope you don’t mind me re‐opening it.
