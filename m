From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vl-convert-python: init at 1.7.0
Date: Mon, 14 Apr 2025 14:31:12 +0000
Message-ID: <397233.c2801916851@nixpkgs.nixlore.dev>
In-Reply-To: <397233@nixpkgs.nixlore.dev>
References: <397233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397233#issuecomment-2801916851
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the darwin failure is the same problem seen here: https://github.com/NixOS/nixpkgs/issues/367962

Seems to be in the `deno_ffi` dependency, and if we could patch it to depend on libffi with `features = [ "system" ]` that might work.

Unfortunately there seem to be multiple layers of vendoring going on, a bit of a complicated build system.
