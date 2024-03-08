From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.aws-c-cal: Fix dlopen assertion
Date: Fri, 08 Mar 2024 07:45:30 +0000
Message-ID: <294221.c1985203821@nixpkgs.nixlore.dev>
In-Reply-To: <294221@nixpkgs.nixlore.dev>
References: <294221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294221#issuecomment-1985203821
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it turns out the new assertions are simply wrong. The `module` pointer should not be `NULL` if the library is a `.so`, but will be if it is. I just removed the assertions from the patch, this might result in worse abort messages, but will be easier to maintain.
