From: "th3voic3" <th3voic3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Tue, 22 Jul 2025 09:18:21 +0000
Message-ID: <392710.c3101821277@nixpkgs.nixlore.dev>
In-Reply-To: <392710@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#issuecomment-3101821277
X-GitHub-Login: th3voic3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference since I needed this to migrate from the docker version I have the following in my module:
`services.postgresql = {
      extensions = ps: with ps; [pgvector vectorchord];
      settings.shared_preload_libraries = ["vchord"];
    };`
