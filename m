From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix codeowner workflow for branches starting with "pr"
Date: Fri, 11 Oct 2024 02:03:10 +0000
Message-ID: <347831.c2406396357@nixpkgs.nixlore.dev>
In-Reply-To: <347831@nixpkgs.nixlore.dev>
References: <347831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347831#issuecomment-2406396357
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it looks like `/` creates nested directories in the file system, so `pr/foo` and `pr` would try to create two files at those locations, which obviously doesn't work, which is why `-` is fine :)

But yeah that's definitely a bug in the code here
