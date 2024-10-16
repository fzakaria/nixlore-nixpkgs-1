From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.r5r breaks as a nix package
Date: Wed, 16 Oct 2024 22:45:21 +0000
Message-ID: <319277.c2418093921@nixpkgs.nixlore.dev>
In-Reply-To: <319277@nixpkgs.nixlore.dev>
References: <319277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319277#issuecomment-2418093921
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You haven't provided the `data_dir` argument to the `setup_r5()` function. Assuming the example given in the documentation (`system.file("extdata/poa", package = "r5r")`) this fails as `setup_r5` seems to expect  it to be a writable location. This isn't really a nix issue, global installations typically do not allow users to write into these locations. Suggest you place a copy of the data somewhere your user has write permissions, and potentially report the issue upstream as the documentation is a bit misleading.
