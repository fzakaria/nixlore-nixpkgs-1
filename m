From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Thu, 19 Jun 2025 05:35:13 +0000
Message-ID: <413892.c2986669334@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#issuecomment-2986669334
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth

Instead of defining the test inside the module file via meta, would it make more sense to have them declared outside the file via some convention, for example a directory called `test` or file called tests.nix next to the module?
With your current design we would expect many module files to grow in size and also there could be an evaluation overhead when importing the module.

Apart from that, I'm wondering how exactly it would look like if we used this to test the minimal modules list. Essentially we would want to test if each module individually evaluates successfully against the minimal list of modules. I guess, we probably don't want to modify each individual file to add this generic test to `meta`.
