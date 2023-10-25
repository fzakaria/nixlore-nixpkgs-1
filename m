From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: support cross compilation
Date: Wed, 25 Oct 2023 07:11:09 +0000
Message-ID: <263175.c1778649756@nixpkgs.nixlore.dev>
In-Reply-To: <263175@nixpkgs.nixlore.dev>
References: <263175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263175#issuecomment-1778649756
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor i could accommodate that. easiest way would be to keep the same patch that we fetch now, and then in postPatch substituteInPlace the host ssh over this line `ssh = find_program('ssh', required: false)`.

it’s a weird patching-a-patch type of thing though: i could instead fold those together and store the single .patch file in nixpkgs. thoughts?
