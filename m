From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: LANGUAGE is not processed properly
Date: Thu, 22 May 2025 11:34:36 +0000
Message-ID: <409306.c2900890686@nixpkgs.nixlore.dev>
In-Reply-To: <409306@nixpkgs.nixlore.dev>
References: <409306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409306#issuecomment-2900890686
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I think reverting and adding that comment you mentioned is only real solution.

`LANGUAGE` really can't be trivially parsed into a list of valid locales. Even if you write some function that's a perfect one-to-one match with gettext's behaviour, you also need to encode historic data about locales that have at some point been renamed (however rare that is), and also remember to keep that up to date with any that might be in the future. E.g. `nb_NO:no` is a valid, and useful, thing to set `LANGUAGE` to, but `no` isn't the name of any existing locale.
