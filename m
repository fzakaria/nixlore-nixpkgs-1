From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Thu, 21 Nov 2024 20:35:50 +0000
Message-ID: <356831.r2446337652@nixpkgs.nixlore.dev>
In-Reply-To: <356831@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#pullrequestreview-2446337652
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fetchers and the main package are built assuming that packages from MPM must be fetched together, and Matlab must always be fetched together with other packages. This means the user will always need to re-fetch and rebuild `matlab` whenever they want additional software provided by `mpm`, such as Simulink.

Could Matlab and related packages like Simulink be packaged separately and made to depend on one another? That could save the user quite some bandwidth.
