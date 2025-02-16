From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.openai: 1.61.1 -> 1.63.0
Date: Sun, 16 Feb 2025 19:29:03 +0000
Message-ID: <381861.c2661581063@nixpkgs.nixlore.dev>
In-Reply-To: <381861@nixpkgs.nixlore.dev>
References: <381861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381861#issuecomment-2661581063
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bump broke at least mealie.
```
       > ImportError while loading conftest '/build/source/tests/conftest.py'.
       > tests/conftest.py:28: in <module>
       >     from mealie.app import app
       > mealie/app.py:14: in <module>
       >     from mealie.routes import router, spa, utility_routes
       > mealie/routes/__init__.py:3: in <module>
       >     from . import (
       > mealie/routes/admin/__init__.py:3: in <module>
       >     from . import (
       > mealie/routes/admin/admin_debug.py:9: in <module>
       >     from mealie.services.openai import OpenAILocalImage, OpenAIService
       > mealie/services/openai/__init__.py:1: in <module>
       >     from .openai import OpenAIDataInjection, OpenAIImageExternal, OpenAILocalImage, OpenAIService
       > mealie/services/openai/openai.py:10: in <module>
       >     from openai.resources.chat.completions import ChatCompletion
       > E   ImportError: cannot import name 'ChatCompletion' from 'openai.resources.chat.completions' (/nix/store/76ahpz3j66j3a39gary2b7vrgd2bdkwp-python3.12-openai-1.63.0/lib/python3.12/site-packages/openai/resources/chat/completions/__init__.py). Did you mean: 'Completion'?

```
