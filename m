From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.composeAndroidPackages produces broken emulator on aarch64-darwin
Date: Fri, 29 Nov 2024 15:59:26 +0000
Message-ID: <359918.c2508078246@nixpkgs.nixlore.dev>
In-Reply-To: <359918@nixpkgs.nixlore.dev>
References: <359918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359918#issuecomment-2508078246
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you solved the problem! I created [this PR](https://github.com/NixOS/nixpkgs/pull/360151), so please review and check this out to see if it's working on Apple's ARM chips.

> Btw. how about upstreaming android-nixpkgs ? 

I can just give you my opinion here. Obviously I am not the only one to make decision here, so we can discuss more and ping more people.

My personal opinion: my background is in physics so I have to build my argument upon the principles. why do we use Nix in the first place? my answer is because we want to apply reproducibility principle. Its pure functions allow us to have reliable, and reproducible, caches of packages, so I expect to be able to exactly reproduce my build to single bits when I use Nix. Unfortunately we cannot apply these principles on all software in the internet, but Nix is powerful so it can wrap other software and how much further we use Nix to build and package our software, it'll be more reproducible.

After this introduction, let's talk about `android-nixpkgs`. It uses Kotlin to download the whole SDK in one nix package, so if you change a single thing in your SDK description, it has to download the whole thing again! Correct me if I am wrong! We want to cache as much as possible with Nix. In the end, Kotlin is one of my favorite languages, but it doesn't support pure functions, then it cannot reliably cache objects. It's a symptom of all JVM languages. For instance, if you've worked with Gradle enough you would notice it cannot cache properly due to lack of having pure functions.

Side note: if you ask why pure functions are important in caching you need to ask what's pure functions. A pure function is a function that it's output is only depending on its input, so you can cache the output if you think of the input as the keys to the cache.
