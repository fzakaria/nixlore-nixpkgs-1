From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] netbox: 4.1.3 -> 4.1.10
Date: Wed, 25 Dec 2024 23:23:22 +0000
Message-ID: <368036.c2562021977@nixpkgs.nixlore.dev>
In-Reply-To: <368036@nixpkgs.nixlore.dev>
References: <368036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368036#issuecomment-2562021977
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson thank you for trying to get `nixpkgs-review` running. My PC did not finish it either. It appears this touches at least a few hundred packages, likely due to rq etc., and will be quite hefty rebuild.

For at least netbox I can now also confirm that this works with plug-ins (except netbox-documents, checks appear broken) in a full deployment. I updated an existing 4.1.3 instance to 4.1.10 without issues.

For rq2/django-rq3 my main concern is that other upstream netbox versions like 4.0.x and 3.x relay on rq 1.x. They are supposedly breaking API changes and at least netbox 4.0.x relies on rq 1.x (though maybe it can work with v2, idk).
