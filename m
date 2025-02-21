From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: home-assistant (caused by uv upgrade 0.6.1 -> 0.6.2)
Date: Fri, 21 Feb 2025 01:42:29 +0000
Message-ID: <383777.c2673146020@nixpkgs.nixlore.dev>
In-Reply-To: <383777@nixpkgs.nixlore.dev>
References: <383777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383777#issuecomment-2673146020
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, [here is the full log](https://gist.githubusercontent.com/shelvacu/c8f5b903022dbdd1c38f12c378086547/raw/c642aae02886cf2eb7fb1c6a451f2009230a7ec0/build-log.txt) from my build

I assume this is the relevant portion:
```
=================================== FAILURES ===================================
_______ test_setup_hass_takes_longer_than_log_slow_startup[hass_config0] _______
[gw10] linux -- Python 3.13.2 /nix/store/1rp7i946hi7fa2wwx2f66w9jsqjh4n08-python3-3.13.2/bin/python3.13

mock_enable_logging = <AsyncMock name='async_enable_logging' id='140734905715072'>
mock_is_virtual_env = <MagicMock name='is_virtual_env' id='140734905715408'>
mock_mount_local_lib_path = <AsyncMock name='async_mount_local_lib_path' id='140734905713728'>
mock_ensure_config_exists = <AsyncMock name='async_ensure_config_exists' id='140734905714400'>
mock_process_ha_config_upgrade = <MagicMock name='process_ha_config_upgrade' id='140734905717088'>
caplog = <_pytest.logging.LogCaptureFixture object at 0x7fff5d2b0680>

    @pytest.mark.parametrize("hass_config", [{"browser": {}, "frontend": {}}])
    @pytest.mark.usefixtures("mock_hass_config")
    async def test_setup_hass_takes_longer_than_log_slow_startup(
        mock_enable_logging: AsyncMock,
        mock_is_virtual_env: Mock,
        mock_mount_local_lib_path: AsyncMock,
        mock_ensure_config_exists: AsyncMock,
        mock_process_ha_config_upgrade: Mock,
        caplog: pytest.LogCaptureFixture,
    ) -> None:
        """Test it works."""
        verbose = Mock()
        log_rotate_days = Mock()
        log_file = Mock()
        log_no_color = Mock()
    
        async def _async_setup_that_blocks_startup(*args, **kwargs):
            await asyncio.sleep(0.2)
            return True
    
        with (
            patch.object(bootstrap, "LOG_SLOW_STARTUP_INTERVAL", 0.1),
            patch.object(bootstrap, "SLOW_STARTUP_CHECK_INTERVAL", 0.05),
            patch(
                "homeassistant.components.frontend.async_setup",
                side_effect=_async_setup_that_blocks_startup,
            ),
        ):
            await bootstrap.async_setup_hass(
                runner.RuntimeConfig(
                    config_dir=get_test_config_dir(),
                    verbose=verbose,
                    log_rotate_days=log_rotate_days,
                    log_file=log_file,
                    log_no_color=log_no_color,
                    skip_pip=True,
                    recovery_mode=False,
                ),
            )
    
>       assert "Waiting on integrations to complete setup" in caplog.text
E       AssertionError: assert 'Waiting on integrations to complete setup' in '2025-02-21 01:32:14.220 WARNING  MainThread homeassistant.bootstrap:bootstrap.py:313 Skipping pip installation of req...-02-21 01:32:15.692 INFO     MainThread homeassistant.bootstrap:bootstrap.py:514 Home Assistant initialized in 1.46s\n'
E        +  where '2025-02-21 01:32:14.220 WARNING  MainThread homeassistant.bootstrap:bootstrap.py:313 Skipping pip installation of req...-02-21 01:32:15.692 INFO     MainThread homeassistant.bootstrap:bootstrap.py:514 Home Assistant initialized in 1.46s\n' = <_pytest.logging.LogCaptureFixture object at 0x7fff5d2b0680>.text

_async_setup_that_blocks_startup = <function test_setup_hass_takes_longer_than_log_slow_startup.<locals>._async_setup_that_blocks_startup at 0x7fff5d53bba0>
caplog     = <_pytest.logging.LogCaptureFixture object at 0x7fff5d2b0680>
log_file   = <Mock id='140734905716080'>
log_no_color = <Mock id='140734905716416'>
log_rotate_days = <Mock id='140734905715744'>
mock_enable_logging = <AsyncMock name='async_enable_logging' id='140734905715072'>
mock_ensure_config_exists = <AsyncMock name='async_ensure_config_exists' id='140734905714400'>
mock_is_virtual_env = <MagicMock name='is_virtual_env' id='140734905715408'>
mock_mount_local_lib_path = <AsyncMock name='async_mount_local_lib_path' id='140734905713728'>
mock_process_ha_config_upgrade = <MagicMock name='process_ha_config_upgrade' id='140734905717088'>
verbose    = <Mock id='140734905722128'>

tests/test_bootstrap.py:725: AssertionError
----------------------------- Captured stderr call -----------------------------
```
It seems to be a timing-based issue, should this test just be skipped?
