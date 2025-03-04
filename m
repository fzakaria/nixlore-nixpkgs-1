From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2025.2.1 -> 2025.2.2
Date: Tue, 04 Mar 2025 18:35:01 +0000
Message-ID: <386880.c2698556720@nixpkgs.nixlore.dev>
In-Reply-To: <386880@nixpkgs.nixlore.dev>
References: <386880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386880#issuecomment-2698556720
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, you're right.
```
E       AssertionError: assert {'bluetooth':...ervices': []}} == {'bluetooth':...ervices': []}}
E
E         Omitting 2 identical items, use -vv to show
E         Differing items:
E         {'storage_data': {'api_version': {'major': 99, 'minor': 99}, 'device_info': {'bluetooth_mac_address': '', 'bluetooth_proxy_feature_flags..
E
E         ...Full output truncated (2 lines hidden), use '-vv' to show
```
should we report it to the upstream then?

full error
```
_______________________ test_diagnostics_with_bluetooth ________________________

hass = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7ffece653100>
mock_bluetooth_entry_with_raw_adv = <tests.components.esphome.conftest.MockESPHomeDevice object at 0x7ffecee2a510>

    async def test_diagnostics_with_bluetooth(
        hass: HomeAssistant,
        hass_client: ClientSessionGenerator,
        mock_bluetooth_entry_with_raw_adv: MockESPHomeDevice,
    ) -> None:
        """Test diagnostics for config entry with Bluetooth."""
        scanner = bluetooth.async_scanner_by_source(hass, "11:22:33:44:55:AA")
        assert scanner is not None
        assert scanner.connectable is True
        entry = mock_bluetooth_entry_with_raw_adv.entry
        result = await get_diagnostics_for_config_entry(hass, hass_client, entry)
>       assert result == {
            "bluetooth": {
                "available": True,
                "connections_free": 0,
                "connections_limit": 0,
                "scanner": {
                    "connectable": True,
                    "discovered_device_timestamps": {},
                    "discovered_devices_and_advertisement_data": [],
                    "last_detection": ANY,
                    "monotonic_time": ANY,
                    "name": "test (11:22:33:44:55:AA)",
                    "scanning": True,
                    "source": "11:22:33:44:55:AA",
                    "start_time": ANY,
                    "time_since_last_device_detection": {},
                    "type": "ESPHomeScanner",
                },
            },
            "config": {
                "created_at": ANY,
                "data": {
                    "device_name": "test",
                    "host": "test.local",
                    "password": "",
                    "port": 6053,
                },
                "disabled_by": None,
                "discovery_keys": {},
                "domain": "esphome",
                "entry_id": ANY,
                "minor_version": 1,
                "modified_at": ANY,
                "options": {"allow_service_calls": False},
                "pref_disable_new_entities": False,
                "pref_disable_polling": False,
                "source": "user",
                "title": "Mock Title",
                "unique_id": "11:22:33:44:55:aa",
                "version": 1,
            },
            "storage_data": {
                "api_version": {"major": 99, "minor": 99},
                "device_info": {
                    "bluetooth_proxy_feature_flags": 63,
                    "compilation_time": "",
                    "esphome_version": "1.0.0",
                    "friendly_name": "Test",
                    "has_deep_sleep": False,
                    "legacy_bluetooth_proxy_version": 0,
                    "mac_address": "**REDACTED**",
                    "manufacturer": "",
                    "model": "",
                    "name": "test",
                    "project_name": "",
                    "project_version": "",
                    "suggested_area": "",
                    "uses_password": False,
                    "legacy_voice_assistant_version": 0,
                    "voice_assistant_feature_flags": 0,
                    "webserver_port": 0,
                },
                "services": [],
            },
        }
E       AssertionError: assert {'bluetooth':...ervices': []}} == {'bluetooth':...ervices': []}}
E
E         Omitting 2 identical items, use -vv to show
E         Differing items:
E         {'storage_data': {'api_version': {'major': 99, 'minor': 99}, 'device_info': {'bluetooth_mac_address': '', 'bluetooth_proxy_feature_flags..
E
E         ...Full output truncated (2 lines hidden), use '-vv' to show

entry      = <ConfigEntry entry_id=01JNH3JRA5D560EYJ1TWHTKR44 version=1 domain=esphome title=Mock Title state=ConfigEntryState.LOADED unique_id=11:22:33:44:55:aa>
hass       = <HomeAssistant RUNNING>
hass_client = <function hass_client.<locals>.auth_client at 0x7ffece653100>
mock_bluetooth_entry_with_raw_adv = <tests.components.esphome.conftest.MockESPHomeDevice object at 0x7ffecee2a510>
result     = {'bluetooth': {'available': True, 'connections_free': 0, 'connections_limit': 0, 'scanner': {'connectable': True, 'dis...s': '', 'bluetooth_proxy_feature_flags': 63, 'compilation_time': '', 'esphome>
scanner    = <bleak_esphome.backend.scanner.ESPHomeScanner object at 0x7ffece684670>

tests/components/esphome/test_diagnostics.py:45: AssertionError
```
