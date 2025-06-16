From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mcp-server: init at 0.5.4
Date: Mon, 16 Jun 2025 19:07:03 +0000
Message-ID: <417101.c2977768629@nixpkgs.nixlore.dev>
In-Reply-To: <417101@nixpkgs.nixlore.dev>
References: <417101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417101#issuecomment-2977768629
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda any specific examples? I'm on my 20th django nix package and they just use pythonImportsCheck and skip tests :sweat_smile: 

I'm afraid that this case is different as upstream imports Django settings at import time and not dynamically, but I''ve managed to avoid this error by doing the following:

import django
from django.conf import settings
settings.configure()  # Add your settings here if needed
django.setup()
import mcp_server

Not sure if it's the correct way, but I'll try to add this to pythonImportsCheck
