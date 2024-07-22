From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.python.pkgs.pytest-homeassistant-custom-component: init at 0.13.147
Date: Mon, 22 Jul 2024 15:09:06 +0000
Message-ID: <329121.c2243196892@nixpkgs.nixlore.dev>
In-Reply-To: <329121@nixpkgs.nixlore.dev>
References: <329121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329121#issuecomment-2243196892
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now get
```
_______________________________ test_async_setup _______________________________

hass = <async_generator object hass at 0x7ffff183aac0>

    @pytest.mark.asyncio
    async def test_async_setup(hass):
        """Test the component gets setup."""
>       assert await async_setup_component(hass, DOMAIN, {}) is True

tests/test_init.py:12: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

hass = <async_generator object hass at 0x7ffff183aac0>, domain = 'govee_lan'
config = {}

    async def async_setup_component(
        hass: core.HomeAssistant, domain: str, config: ConfigType
    ) -> bool:
        """Set up a component and all its dependencies.
    
        This method is a coroutine.
        """
>       if domain in hass.config.components:
E       AttributeError: 'async_generator' object has no attribute 'config'
```
and that sounds more like the internal Home Assistant API changed.
