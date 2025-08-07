From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geph5: GUI login fails with "missing field 'obfs_key'" error
Date: Thu, 07 Aug 2025 07:29:53 +0000
Message-ID: <419271.c3162875447@nixpkgs.nixlore.dev>
In-Reply-To: <419271@nixpkgs.nixlore.dev>
References: <419271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419271#issuecomment-3162875447
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not an issue of the nixpkgs package. The obfs_key is introduced in https://github.com/geph-official/geph5/commit/0f4ff357b431dce376a112741ec2478a750bb9ce which is simply an encoded string of the access_key_id and secret_access_key. These values arr available in the default setting https://github.com/geph-official/geph5/blob/master/binaries/geph5-client-gui/src/settings_default.yaml.base32. This file is not updated though so the program doesn't work anymore. You can decode this file with `cat binaries/geph5-client-gui/src/settings_default.yaml.base32 | tr '0123456789ABCDEFGHJKMNPQRSTVWXYZ' 'ABCDEFGHIJKLMNOPQRSTUVWXYZ234567' | base32 --decode`. But even if I revert this commit, it doesn't work.
