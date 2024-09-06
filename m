From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "patchelf: wrong ELF type" messages from audit-tmpdir.sh setup hook when building
Date: Fri, 06 Sep 2024 07:46:32 +0000
Message-ID: <334969.c2333452456@nixpkgs.nixlore.dev>
In-Reply-To: <334969@nixpkgs.nixlore.dev>
References: <334969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334969#issuecomment-2333452456
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bjornfor Here is a version with only one additional subprocess call and only when the file is already determined to be an ELF file: [pdietl@5373e7d](https://github.com/pdietl/nixpkgs/commit/5373e7d31041b6013c600ffce76362d64afbe144)

That looks much better. (I would rename the variable "type" to something else, to avoid shadowing the `type` built-in.) I don't know the average ratio of ELF/non-ELF files the hook has to process, but surely the new version must perform a lot better / not much worse than the original? Bonus for benchmark data :-)
