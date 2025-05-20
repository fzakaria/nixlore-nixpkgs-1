From: "fayalalebrun" <fayalalebrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.0.8
Date: Tue, 20 May 2025 16:28:25 +0000
Message-ID: <349198.c2895114817@nixpkgs.nixlore.dev>
In-Reply-To: <349198@nixpkgs.nixlore.dev>
References: <349198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349198#issuecomment-2895114817
X-GitHub-Login: fayalalebrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stereomato I got it to work and updated to 0.0.9 here: https://github.com/fayalalebrun/nixpkgs/tree/init-intel-lpmd

The problem is that intel_lpmd first uses its built-in settings before looking for any other to settings file. And furthermore, it wants to install those settings files during `make install`. In order to fix it, I made sure intel_lpmd looks in the /etc/ directory for settings and it does not install any of its settings file. That being said, it would probably make sense to at least take those default files as a starting point.
