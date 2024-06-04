From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.covidsymptom: fix build
Date: Tue, 04 Jun 2024 20:46:22 +0000
Message-ID: <317033.c2148388717@nixpkgs.nixlore.dev>
In-Reply-To: <317033@nixpkgs.nixlore.dev>
References: <317033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317033#issuecomment-2148388717
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 `covidsymptomdata.R` is a script describing how to generate the files in `data/`. In fact, when you run it, it will recreate the identical rda files. The byte-compiling step would compile all the `*.R` files in the `R/` folder, including this one. I fails, because it assigns the result of a function that's trying to read url-s, so in order to byte compile the variable, it has to download the file, which it can't.

It's good practice to include the script that generates your data, but I believe it shouldn't be in `R/`. I remember something like inst/data or something similar. Anyway, I just remove that script, and it's good, I won't miss it.
