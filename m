From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gysmo: init at 0.2.0
Date: Fri, 30 May 2025 19:56:02 +0000
Message-ID: <404903.c2923357580@nixpkgs.nixlore.dev>
In-Reply-To: <404903@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903#issuecomment-2923357580
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'd be happy to explain: 

1. The tests should be rewritten to not be hardcoded to the user home directory and instead test files should be in your source code. Integration tests could be tricky to implement with system fetchers so make sure to separate your personal integration tests with your test cases itself.
2. I'm not an expert in Go modules, but if you set up your go build system on the project end correctly nix should automatically be able to install itself properly without a need for to override build phases. If you look at other Go packages in nixpkgs, they don't use their own build script.
3. Also try to write a project `meta.longDescription` if you can (it takes in markdown compatible syntax) as well as make the description more specific to the terminal.
4.  If you're trying to advertise package availability I'd recommend using a third-party database like [Repology](https://repology.org/) in your README.
