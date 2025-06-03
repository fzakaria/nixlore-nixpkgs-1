From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: change `cfg.database.createDatabase` default from `true` to `false`
Date: Tue, 03 Jun 2025 10:55:39 +0000
Message-ID: <413498.c2934677367@nixpkgs.nixlore.dev>
In-Reply-To: <413498@nixpkgs.nixlore.dev>
References: <413498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413498#issuecomment-2934677367
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are supposed to set `createDatabase` to false if you configure your database manually.
I think `createDatabase` defaulting to true is the the better option for most users.

Searching for users which [disable createDatabase on GitHub](https://github.com/search?q=language%3Anix+%22services.forgejo%22+AND+%22enable+%3D+true%3B%22+AND+%22createDatabase+%3D+false%3B%22&type=code) gives 16 results.
While searching for matches which [don't disable it](https://github.com/search?q=language%3Anix+%22services.forgejo%22+AND+%22enable+%3D+true%3B%22+AND+%28NOT+%22createDatabase+%3D+false%3B%22%29&type=code) gives 300 results.
