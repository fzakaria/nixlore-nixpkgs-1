From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.python-novaclient
Date: Tue, 23 Apr 2024 10:42:06 +0000
Message-ID: <306246.c2071978145@nixpkgs.nixlore.dev>
In-Reply-To: <306246@nixpkgs.nixlore.dev>
References: <306246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306246#issuecomment-2071978145
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a bug in `novaclient` itself - Python 3.11.9 changed `argparse.ArgumentParser._get_option_tuples` to return a 4-tuple instead of a 3-tuple, but `novaclient` still expects it to be a 3-tuple.
