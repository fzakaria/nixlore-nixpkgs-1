From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/nix: convert buildMachines to an attrset to allow overriding
Date: Fri, 21 Jun 2024 13:24:40 +0000
Message-ID: <321305.c2182749932@nixpkgs.nixlore.dev>
In-Reply-To: <321305@nixpkgs.nixlore.dev>
References: <321305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321305#issuecomment-2182749932
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think there is a need for ordering, we don't have any explicit ordering when using an attrset, do we? Or maybe I'm missing something?
> 
> I want to be able to override though, that's why I'd like this to be an attrset instead of a list.

Sorry, I initially misread.

Though I'm not convinced. The list of machines ultimately is a list for Nix(cpp), so exposing it as an attrset just for the sake of being able to set various aspects of individual builders from different places feels like a workaround for a lack of features in the module system.

I think the cleaner way to solve that usecase would be to write a module downstream, allowing you to have that attrset as config in your module, and then ultimately configuring the Nixpkgs one.
