From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.caldav: 1.6.0 -> 2.0.1
Date: Mon, 14 Jul 2025 19:03:25 +0000
Message-ID: <419455.c3070649983@nixpkgs.nixlore.dev>
In-Reply-To: <419455@nixpkgs.nixlore.dev>
References: <419455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419455#issuecomment-3070649983
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the homeassistant breakage also due to dependency on vobject? I can easily revert that change and make a new release if that is needed.

Yes but this can be fixed in Home Assistant.
@tobixen Do you think it's better to declare a dependency on vobject in Home Assistant or to add it back as a dependency of caldav?

abbreviated test log
```
============================= test session starts ==============================
platform linux -- Python 3.13.5, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: asyncio-0.26.0, aiohttp-1.1.0, pytest_freezer-0.4.9, mock-3.14.1, socket-0.7.0, timeout-2.4.0, unordered-0.6.1, xdist-3.6.1, requests-mock-1.12.1, respx-0.22.0, anyio-4.9.0, syrupy-4.9.1
asyncio: mode=Mode.AUTO, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
collecting ... 
collecting 58 items                                                            
collected 100 items                                                            

tests/components/caldav/test_calendar.py ....FFFFFFF..FFFFFFFFFFFFFFFFFF [ 31%]
FFFFFFF...FF.F.                                                          [ 46%]
tests/components/caldav/test_config_flow.py ............                 [ 58%]
tests/components/caldav/test_init.py ......                              [ 64%]
tests/components/caldav/test_todo.py .FF.F.....FFFF.FFFFFFFFFFFFFFFFFFFF [ 99%]
F                                                                        [100%]

=================================== FAILURES ===================================
___________________________ test_ongoing_event[UTC] ____________________________

hass = <HomeAssistant RUNNING>
setup_platform_cb = <function mock_setup_platform_cb.<locals>._run at 0x7fffeeb7da80>

    @pytest.mark.parametrize("tz", [UTC])
    @freeze_time(_local_datetime(17, 45))
    async def test_ongoing_event(
        hass: HomeAssistant, setup_platform_cb: Callable[[], Awaitable[None]]
    ) -> None:
        """Test that the ongoing event is returned."""
        await setup_platform_cb()
    
        state = hass.states.get(TEST_ENTITY)
        assert state
        assert state.name == CALENDAR_NAME
>       assert state.state == STATE_ON
E       AssertionError: assert 'off' == 'on'
E         
E         - on
E         + off

hass       = <HomeAssistant RUNNING>
setup_platform_cb = <function mock_setup_platform_cb.<locals>._run at 0x7fffeeb7da80>
state      = <state calendar.example=off; offset_reached=False, friendly_name=Example @ 2017-11-27T17:45:00+00:00>

tests/components/caldav/test_calendar.py:448: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded calendar from homeassistant.components.calendar
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.loader:Loaded caldav from homeassistant.components.caldav
INFO:homeassistant.setup:Setting up calendar
INFO:homeassistant.components.calendar:Setting up caldav.calendar
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
------------------------------ Captured log call -------------------------------
2017-11-27 17:45:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded calendar from homeassistant.components.calendar
2017-11-27 17:45:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded http from homeassistant.components.http
2017-11-27 17:45:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2017-11-27 17:45:00.000 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2017-11-27 17:45:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded caldav from homeassistant.components.caldav
2017-11-27 17:45:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2017-11-27 17:45:00.000 INFO     MainThread homeassistant.components.calendar:entity_platform.py:367 Setting up caldav.calendar
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:45:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
__________________________ test_just_ended_event[UTC] __________________________

hass = <HomeAssistant RUNNING>
setup_platform_cb = <function mock_setup_platform_cb.<locals>._run at 0x7fffec581940>

    @pytest.mark.parametrize("tz", [UTC])
    @freeze_time(_local_datetime(17, 30))
    async def test_just_ended_event(
        hass: HomeAssistant, setup_platform_cb: Callable[[], Awaitable[None]]
    ) -> None:
        """Test that the next ongoing event is returned."""
        await setup_platform_cb()
    
        state = hass.states.get(TEST_ENTITY)
        assert state
        assert state.name == CALENDAR_NAME
>       assert state.state == STATE_ON
E       AssertionError: assert 'off' == 'on'
E         
E         - on
E         + off

hass       = <HomeAssistant RUNNING>
setup_platform_cb = <function mock_setup_platform_cb.<locals>._run at 0x7fffec581940>
state      = <state calendar.example=off; offset_reached=False, friendly_name=Example @ 2017-11-27T17:30:00+00:00>

tests/components/caldav/test_calendar.py:472: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded calendar from homeassistant.components.calendar
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.loader:Loaded caldav from homeassistant.components.caldav
INFO:homeassistant.setup:Setting up calendar
INFO:homeassistant.components.calendar:Setting up caldav.calendar
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
------------------------------ Captured log call -------------------------------
2017-11-27 17:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded calendar from homeassistant.components.calendar
2017-11-27 17:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded http from homeassistant.components.http
2017-11-27 17:30:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2017-11-27 17:30:00.000 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2017-11-27 17:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded caldav from homeassistant.components.caldav
2017-11-27 17:30:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2017-11-27 17:30:00.000 INFO     MainThread homeassistant.components.calendar:entity_platform.py:367 Setting up caldav.calendar
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
_____________________ test_ongoing_event_different_tz[UTC] _____________________

hass = <HomeAssistant RUNNING>
setup_platform_cb = <function mock_setup_platform_cb.<locals>._run at 0x7fffec6a7380>

    @pytest.mark.parametrize("tz", [UTC])
    @freeze_time(_local_datetime(17, 00))
    async def test_ongoing_event_different_tz(
        hass: HomeAssistant, setup_platform_cb: Callable[[], Awaitable[None]]
    ) -> None:
        """Test that the ongoing event with another timezone is returned."""
        await setup_platform_cb()
    
        state = hass.states.get(TEST_ENTITY)
        assert state
        assert state.name == CALENDAR_NAME
>       assert state.state == STATE_ON
E       AssertionError: assert 'off' == 'on'
E         
E         - on
E         + off

hass       = <HomeAssistant RUNNING>
setup_platform_cb = <function mock_setup_platform_cb.<locals>._run at 0x7fffec6a7380>
state      = <state calendar.example=off; offset_reached=False, friendly_name=Example @ 2017-11-27T17:00:00+00:00>

tests/components/caldav/test_calendar.py:496: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded calendar from homeassistant.components.calendar
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.loader:Loaded caldav from homeassistant.components.caldav
INFO:homeassistant.setup:Setting up calendar
INFO:homeassistant.components.calendar:Setting up caldav.calendar
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
------------------------------ Captured log call -------------------------------
2017-11-27 17:00:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded calendar from homeassistant.components.calendar
2017-11-27 17:00:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded http from homeassistant.components.http
2017-11-27 17:00:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2017-11-27 17:00:00.000 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2017-11-27 17:00:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded caldav from homeassistant.components.caldav
2017-11-27 17:00:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2017-11-27 17:00:00.000 INFO     MainThread homeassistant.components.calendar:entity_platform.py:367 Setting up caldav.calendar
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 17:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
__________________ test_ongoing_floating_event_returned[UTC] ___________________

hass = <HomeAssistant RUNNING>
setup_platform_cb = <function mock_setup_platform_cb.<locals>._run at 0x7fffeeb7c7c0>

    @pytest.mark.parametrize("tz", [UTC])
    @freeze_time(_local_datetime(19, 10))
    async def test_ongoing_floating_event_returned(
        hass: HomeAssistant, setup_platform_cb: Callable[[], Awaitable[None]]
    ) -> None:
        """Test that floating events without timezones work."""
        await setup_platform_cb()
    
        state = hass.states.get(TEST_ENTITY)
        assert state
        assert state.name == CALENDAR_NAME
>       assert state.state == STATE_ON
E       AssertionError: assert 'off' == 'on'
E         
E         - on
E         + off

hass       = <HomeAssistant RUNNING>
setup_platform_cb = <function mock_setup_platform_cb.<locals>._run at 0x7fffeeb7c7c0>
state      = <state calendar.example=off; offset_reached=False, friendly_name=Example @ 2017-11-27T19:10:00+00:00>

tests/components/caldav/test_calendar.py:520: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded calendar from homeassistant.components.calendar
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.loader:Loaded caldav from homeassistant.components.caldav
INFO:homeassistant.setup:Setting up calendar
INFO:homeassistant.components.calendar:Setting up caldav.calendar
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
------------------------------ Captured log call -------------------------------
2017-11-27 19:10:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded calendar from homeassistant.components.calendar
2017-11-27 19:10:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded http from homeassistant.components.http
2017-11-27 19:10:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2017-11-27 19:10:00.000 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2017-11-27 19:10:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded caldav from homeassistant.components.caldav
2017-11-27 19:10:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2017-11-27 19:10:00.000 INFO     MainThread homeassistant.components.calendar:entity_platform.py:367 Setting up caldav.calendar
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 19:10:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
_____________________ test_ongoing_event_with_offset[UTC] ______________________

hass = <HomeAssistant RUNNING>
setup_platform_cb = <function mock_setup_platform_cb.<locals>._run at 0x7fffee7840e0>

    @pytest.mark.parametrize("tz", [UTC])
    @freeze_time(_local_datetime(8, 30))
    async def test_ongoing_event_with_offset(
        hass: HomeAssistant, setup_platform_cb: Callable[[], Awaitable[None]]
    ) -> None:
        """Test that the offset is taken into account."""
        await setup_platform_cb()
    
        state = hass.states.get(TEST_ENTITY)
        assert state
        assert state.name == CALENDAR_NAME
        assert state.state == STATE_OFF
>       assert dict(state.attributes) == {
            "friendly_name": CALENDAR_NAME,
            "message": "This is an offset event",
            "all_day": False,
            "offset_reached": True,
            "start_time": "2017-11-27 10:00:00",
            "end_time": "2017-11-27 11:00:00",
            "location": "Hamburg",
            "description": "Surprisingly shiny",
        }
E       AssertionError: assert {'friendly_na...ached': False} == {'all_day': F...Example', ...}
E         
E         Omitting 1 identical items, use -vv to show
E         Differing items:
E         {'offset_reached': False} != {'offset_reached': True}
E         Right contains 6 more items:
E         {'all_day': False,
E          'description': 'Surprisingly shiny',...
E         
E         ...Full output truncated (5 lines hidden), use '-vv' to show

hass       = <HomeAssistant RUNNING>
setup_platform_cb = <function mock_setup_platform_cb.<locals>._run at 0x7fffee7840e0>
state      = <state calendar.example=off; offset_reached=False, friendly_name=Example @ 2017-11-27T08:30:00+00:00>

tests/components/caldav/test_calendar.py:545: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded calendar from homeassistant.components.calendar
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.loader:Loaded caldav from homeassistant.components.caldav
INFO:homeassistant.setup:Setting up calendar
INFO:homeassistant.components.calendar:Setting up caldav.calendar
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
------------------------------ Captured log call -------------------------------
2017-11-27 08:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded calendar from homeassistant.components.calendar
2017-11-27 08:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded http from homeassistant.components.http
2017-11-27 08:30:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2017-11-27 08:30:00.000 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2017-11-27 08:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded caldav from homeassistant.components.caldav
2017-11-27 08:30:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2017-11-27 08:30:00.000 INFO     MainThread homeassistant.components.calendar:entity_platform.py:367 Setting up caldav.calendar
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 08:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
______________________ test_matching_filter[UTC-config0] _______________________

hass = <HomeAssistant RUNNING>
setup_platform_cb = <function mock_setup_platform_cb.<locals>._run at 0x7fffec357ec0>

    @pytest.mark.parametrize(
        ("tz", "config"),
        [
            (
                UTC,
                {
                    "custom_calendars": [
                        {
                            "name": CALENDAR_NAME,
                            "calendar": CALENDAR_NAME,
                            "search": "This is a normal event",
                        }
                    ]
                },
            )
        ],
    )
    @freeze_time(_local_datetime(12, 00))
    async def test_matching_filter(
        hass: HomeAssistant, setup_platform_cb: Callable[[], Awaitable[None]]
    ) -> None:
        """Test that the matching event is returned."""
        await setup_platform_cb()
    
        state = hass.states.get("calendar.example_example")
        assert state
        assert state.name == CALENDAR_NAME
        assert state.state == STATE_OFF
>       assert dict(state.attributes) == {
            "friendly_name": CALENDAR_NAME,
            "message": "This is a normal event",
            "all_day": False,
            "offset_reached": False,
            "start_time": "2017-11-27 17:00:00",
            "end_time": "2017-11-27 18:00:00",
            "location": "Hamburg",
            "description": "Surprisingly rainy",
        }
E       AssertionError: assert {'friendly_na...ached': False} == {'all_day': F...Example', ...}
E         
E         Omitting 2 identical items, use -vv to show
E         Right contains 6 more items:
E         {'all_day': False,
E          'description': 'Surprisingly rainy',
E          'end_time': '2017-11-27 18:00:00',
E          'location': 'Hamburg',...
E         
E         ...Full output truncated (3 lines hidden), use '-vv' to show

hass       = <HomeAssistant RUNNING>
setup_platform_cb = <function mock_setup_platform_cb.<locals>._run at 0x7fffec357ec0>
state      = <state calendar.example_example=off; offset_reached=False, friendly_name=Example @ 2017-11-27T12:00:00+00:00>

tests/components/caldav/test_calendar.py:585: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded calendar from homeassistant.components.calendar
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.loader:Loaded caldav from homeassistant.components.caldav
INFO:homeassistant.setup:Setting up calendar
INFO:homeassistant.components.calendar:Setting up caldav.calendar
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
------------------------------ Captured log call -------------------------------
2017-11-27 12:00:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded calendar from homeassistant.components.calendar
2017-11-27 12:00:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded http from homeassistant.components.http
2017-11-27 12:00:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2017-11-27 12:00:00.000 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2017-11-27 12:00:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded caldav from homeassistant.components.caldav
2017-11-27 12:00:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2017-11-27 12:00:00.000 INFO     MainThread homeassistant.components.calendar:entity_platform.py:367 Setting up caldav.calendar
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
________________ test_matching_filter_real_regexp[UTC-config0] _________________

hass = <HomeAssistant RUNNING>
setup_platform_cb = <function mock_setup_platform_cb.<locals>._run at 0x7fffec5111c0>

    @pytest.mark.parametrize(
        ("tz", "config"),
        [
            (
                UTC,
                {
                    "custom_calendars": [
                        {
                            "name": CALENDAR_NAME,
                            "calendar": CALENDAR_NAME,
                            "search": r".*rainy",
                        }
                    ]
                },
            )
        ],
    )
    @freeze_time(_local_datetime(12, 00))
    async def test_matching_filter_real_regexp(
        hass: HomeAssistant, setup_platform_cb: Callable[[], Awaitable[None]]
    ) -> None:
        """Test that the event matching the regexp is returned."""
    
        await setup_platform_cb()
    
        state = hass.states.get("calendar.example_example")
        assert state
        assert state.name == CALENDAR_NAME
        assert state.state == STATE_OFF
>       assert dict(state.attributes) == {
            "friendly_name": CALENDAR_NAME,
            "message": "This is a normal event",
            "all_day": False,
            "offset_reached": False,
            "start_time": "2017-11-27 17:00:00",
            "end_time": "2017-11-27 18:00:00",
            "location": "Hamburg",
            "description": "Surprisingly rainy",
        }
E       AssertionError: assert {'friendly_na...ached': False} == {'all_day': F...Example', ...}
E         
E         Omitting 2 identical items, use -vv to show
E         Right contains 6 more items:
E         {'all_day': False,
E          'description': 'Surprisingly rainy',
E          'end_time': '2017-11-27 18:00:00',
E          'location': 'Hamburg',...
E         
E         ...Full output truncated (3 lines hidden), use '-vv' to show

hass       = <HomeAssistant RUNNING>
setup_platform_cb = <function mock_setup_platform_cb.<locals>._run at 0x7fffec5111c0>
state      = <state calendar.example_example=off; offset_reached=False, friendly_name=Example @ 2017-11-27T12:00:00+00:00>

tests/components/caldav/test_calendar.py:626: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded calendar from homeassistant.components.calendar
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.loader:Loaded caldav from homeassistant.components.caldav
INFO:homeassistant.setup:Setting up calendar
INFO:homeassistant.components.calendar:Setting up caldav.calendar
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
------------------------------ Captured log call -------------------------------
2017-11-27 12:00:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded calendar from homeassistant.components.calendar
2017-11-27 12:00:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded http from homeassistant.components.http
2017-11-27 12:00:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2017-11-27 12:00:00.000 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2017-11-27 12:00:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded caldav from homeassistant.components.caldav
2017-11-27 12:00:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2017-11-27 12:00:00.000 INFO     MainThread homeassistant.components.calendar:entity_platform.py:367 Setting up caldav.calendar
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:00:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
___________________ test_all_day_event[UTC-target_datetime0] ___________________

hass = <HomeAssistant RUNNING>
freezer = <freezegun.api.FrozenDateTimeFactory object at 0x7fffeec1bc50>
target_datetime = datetime.datetime(2017, 11, 27, 0, 30)

    @pytest.mark.parametrize(
        ("tz", "target_datetime"),
        [
            # Early
            (UTC, datetime.datetime(2017, 11, 27, 0, 30)),
            (AMERICA_NEW_YORK, datetime.datetime(2017, 11, 27, 0, 30)),
            (ASIA_BAGHDAD, datetime.datetime(2017, 11, 27, 0, 30)),
            # Mid
            (UTC, datetime.datetime(2017, 11, 27, 12, 30)),
            (AMERICA_NEW_YORK, datetime.datetime(2017, 11, 27, 12, 30)),
            (ASIA_BAGHDAD, datetime.datetime(2017, 11, 27, 12, 30)),
            # Late
            (UTC, datetime.datetime(2017, 11, 27, 23, 30)),
            (AMERICA_NEW_YORK, datetime.datetime(2017, 11, 27, 23, 30)),
            (ASIA_BAGHDAD, datetime.datetime(2017, 11, 27, 23, 30)),
        ],
    )
    async def test_all_day_event(
        hass: HomeAssistant,
        freezer: FrozenDateTimeFactory,
        target_datetime: datetime.datetime,
    ) -> None:
        """Test that the event lasting the whole day is returned, if it's early in the local day."""
        freezer.move_to(target_datetime.replace(tzinfo=dt_util.get_default_time_zone()))
        assert await async_setup_component(
            hass,
            "calendar",
            {
                "calendar": {
                    **CALDAV_CONFIG,
                    "custom_calendars": [
                        {"name": CALENDAR_NAME, "calendar": CALENDAR_NAME, "search": ".*"}
                    ],
                }
            },
        )
        await hass.async_block_till_done()
    
        state = hass.states.get("calendar.example_example")
        assert state
        assert state.name == CALENDAR_NAME
>       assert state.state == STATE_ON
E       AssertionError: assert 'off' == 'on'
E         
E         - on
E         + off

freezer    = <freezegun.api.FrozenDateTimeFactory object at 0x7fffeec1bc50>
hass       = <HomeAssistant RUNNING>
state      = <state calendar.example_example=off; offset_reached=False, friendly_name=Example @ 2017-11-27T00:30:00+00:00>
target_datetime = datetime.datetime(2017, 11, 27, 0, 30)

tests/components/caldav/test_calendar.py:742: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded calendar from homeassistant.components.calendar
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.loader:Loaded caldav from homeassistant.components.caldav
INFO:homeassistant.setup:Setting up calendar
INFO:homeassistant.components.calendar:Setting up caldav.calendar
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
------------------------------ Captured log call -------------------------------
2017-11-27 00:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded calendar from homeassistant.components.calendar
2017-11-27 00:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded http from homeassistant.components.http
2017-11-27 00:30:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2017-11-27 00:30:00.000 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2017-11-27 00:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded caldav from homeassistant.components.caldav
2017-11-27 00:30:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2017-11-27 00:30:00.000 INFO     MainThread homeassistant.components.calendar:entity_platform.py:367 Setting up caldav.calendar
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 00:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
____________ test_all_day_event[America/New_York-target_datetime1] _____________

hass = <HomeAssistant RUNNING>
freezer = <freezegun.api.FrozenDateTimeFactory object at 0x7fffec18c5f0>
target_datetime = datetime.datetime(2017, 11, 27, 0, 30)

    @pytest.mark.parametrize(
        ("tz", "target_datetime"),
        [
            # Early
            (UTC, datetime.datetime(2017, 11, 27, 0, 30)),
            (AMERICA_NEW_YORK, datetime.datetime(2017, 11, 27, 0, 30)),
            (ASIA_BAGHDAD, datetime.datetime(2017, 11, 27, 0, 30)),
            # Mid
            (UTC, datetime.datetime(2017, 11, 27, 12, 30)),
            (AMERICA_NEW_YORK, datetime.datetime(2017, 11, 27, 12, 30)),
            (ASIA_BAGHDAD, datetime.datetime(2017, 11, 27, 12, 30)),
            # Late
            (UTC, datetime.datetime(2017, 11, 27, 23, 30)),
            (AMERICA_NEW_YORK, datetime.datetime(2017, 11, 27, 23, 30)),
            (ASIA_BAGHDAD, datetime.datetime(2017, 11, 27, 23, 30)),
        ],
    )
    async def test_all_day_event(
        hass: HomeAssistant,
        freezer: FrozenDateTimeFactory,
        target_datetime: datetime.datetime,
    ) -> None:
        """Test that the event lasting the whole day is returned, if it's early in the local day."""
        freezer.move_to(target_datetime.replace(tzinfo=dt_util.get_default_time_zone()))
        assert await async_setup_component(
            hass,
            "calendar",
            {
                "calendar": {
                    **CALDAV_CONFIG,
                    "custom_calendars": [
                        {"name": CALENDAR_NAME, "calendar": CALENDAR_NAME, "search": ".*"}
                    ],
                }
            },
        )
        await hass.async_block_till_done()
    
        state = hass.states.get("calendar.example_example")
        assert state
        assert state.name == CALENDAR_NAME
>       assert state.state == STATE_ON
E       AssertionError: assert 'off' == 'on'
E         
E         - on
E         + off

freezer    = <freezegun.api.FrozenDateTimeFactory object at 0x7fffec18c5f0>
hass       = <HomeAssistant RUNNING>
state      = <state calendar.example_example=off; offset_reached=False, friendly_name=Example @ 2017-11-27T00:30:00-05:00>
target_datetime = datetime.datetime(2017, 11, 27, 0, 30)

tests/components/caldav/test_calendar.py:742: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded calendar from homeassistant.components.calendar
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.loader:Loaded caldav from homeassistant.components.caldav
INFO:homeassistant.setup:Setting up calendar
INFO:homeassistant.components.calendar:Setting up caldav.calendar
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
------------------------------ Captured log call -------------------------------
2017-11-27 05:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded calendar from homeassistant.components.calendar
2017-11-27 05:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded http from homeassistant.components.http
2017-11-27 05:30:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2017-11-27 05:30:00.000 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2017-11-27 05:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded caldav from homeassistant.components.caldav
2017-11-27 05:30:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2017-11-27 05:30:00.000 INFO     MainThread homeassistant.components.calendar:entity_platform.py:367 Setting up caldav.calendar
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 05:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
______________ test_all_day_event[Asia/Baghdad-target_datetime2] _______________

hass = <HomeAssistant RUNNING>
freezer = <freezegun.api.FrozenDateTimeFactory object at 0x7fffec50fd40>
target_datetime = datetime.datetime(2017, 11, 27, 0, 30)

    @pytest.mark.parametrize(
        ("tz", "target_datetime"),
        [
            # Early
            (UTC, datetime.datetime(2017, 11, 27, 0, 30)),
            (AMERICA_NEW_YORK, datetime.datetime(2017, 11, 27, 0, 30)),
            (ASIA_BAGHDAD, datetime.datetime(2017, 11, 27, 0, 30)),
            # Mid
            (UTC, datetime.datetime(2017, 11, 27, 12, 30)),
            (AMERICA_NEW_YORK, datetime.datetime(2017, 11, 27, 12, 30)),
            (ASIA_BAGHDAD, datetime.datetime(2017, 11, 27, 12, 30)),
            # Late
            (UTC, datetime.datetime(2017, 11, 27, 23, 30)),
            (AMERICA_NEW_YORK, datetime.datetime(2017, 11, 27, 23, 30)),
            (ASIA_BAGHDAD, datetime.datetime(2017, 11, 27, 23, 30)),
        ],
    )
    async def test_all_day_event(
        hass: HomeAssistant,
        freezer: FrozenDateTimeFactory,
        target_datetime: datetime.datetime,
    ) -> None:
        """Test that the event lasting the whole day is returned, if it's early in the local day."""
        freezer.move_to(target_datetime.replace(tzinfo=dt_util.get_default_time_zone()))
        assert await async_setup_component(
            hass,
            "calendar",
            {
                "calendar": {
                    **CALDAV_CONFIG,
                    "custom_calendars": [
                        {"name": CALENDAR_NAME, "calendar": CALENDAR_NAME, "search": ".*"}
                    ],
                }
            },
        )
        await hass.async_block_till_done()
    
        state = hass.states.get("calendar.example_example")
        assert state
        assert state.name == CALENDAR_NAME
>       assert state.state == STATE_ON
E       AssertionError: assert 'off' == 'on'
E         
E         - on
E         + off

freezer    = <freezegun.api.FrozenDateTimeFactory object at 0x7fffec50fd40>
hass       = <HomeAssistant RUNNING>
state      = <state calendar.example_example=off; offset_reached=False, friendly_name=Example @ 2017-11-27T00:30:00+03:00>
target_datetime = datetime.datetime(2017, 11, 27, 0, 30)

tests/components/caldav/test_calendar.py:742: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded calendar from homeassistant.components.calendar
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.loader:Loaded caldav from homeassistant.components.caldav
INFO:homeassistant.setup:Setting up calendar
INFO:homeassistant.components.calendar:Setting up caldav.calendar
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
------------------------------ Captured log call -------------------------------
2017-11-26 21:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded calendar from homeassistant.components.calendar
2017-11-26 21:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded http from homeassistant.components.http
2017-11-26 21:30:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2017-11-26 21:30:00.000 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2017-11-26 21:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded caldav from homeassistant.components.caldav
2017-11-26 21:30:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2017-11-26 21:30:00.000 INFO     MainThread homeassistant.components.calendar:entity_platform.py:367 Setting up caldav.calendar
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-26 21:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
___________________ test_all_day_event[UTC-target_datetime3] ___________________

hass = <HomeAssistant RUNNING>
freezer = <freezegun.api.FrozenDateTimeFactory object at 0x7fffec3c2430>
target_datetime = datetime.datetime(2017, 11, 27, 12, 30)

    @pytest.mark.parametrize(
        ("tz", "target_datetime"),
        [
            # Early
            (UTC, datetime.datetime(2017, 11, 27, 0, 30)),
            (AMERICA_NEW_YORK, datetime.datetime(2017, 11, 27, 0, 30)),
            (ASIA_BAGHDAD, datetime.datetime(2017, 11, 27, 0, 30)),
            # Mid
            (UTC, datetime.datetime(2017, 11, 27, 12, 30)),
            (AMERICA_NEW_YORK, datetime.datetime(2017, 11, 27, 12, 30)),
            (ASIA_BAGHDAD, datetime.datetime(2017, 11, 27, 12, 30)),
            # Late
            (UTC, datetime.datetime(2017, 11, 27, 23, 30)),
            (AMERICA_NEW_YORK, datetime.datetime(2017, 11, 27, 23, 30)),
            (ASIA_BAGHDAD, datetime.datetime(2017, 11, 27, 23, 30)),
        ],
    )
    async def test_all_day_event(
        hass: HomeAssistant,
        freezer: FrozenDateTimeFactory,
        target_datetime: datetime.datetime,
    ) -> None:
        """Test that the event lasting the whole day is returned, if it's early in the local day."""
        freezer.move_to(target_datetime.replace(tzinfo=dt_util.get_default_time_zone()))
        assert await async_setup_component(
            hass,
            "calendar",
            {
                "calendar": {
                    **CALDAV_CONFIG,
                    "custom_calendars": [
                        {"name": CALENDAR_NAME, "calendar": CALENDAR_NAME, "search": ".*"}
                    ],
                }
            },
        )
        await hass.async_block_till_done()
    
        state = hass.states.get("calendar.example_example")
        assert state
        assert state.name == CALENDAR_NAME
>       assert state.state == STATE_ON
E       AssertionError: assert 'off' == 'on'
E         
E         - on
E         + off

freezer    = <freezegun.api.FrozenDateTimeFactory object at 0x7fffec3c2430>
hass       = <HomeAssistant RUNNING>
state      = <state calendar.example_example=off; offset_reached=False, friendly_name=Example @ 2017-11-27T12:30:00+00:00>
target_datetime = datetime.datetime(2017, 11, 27, 12, 30)

tests/components/caldav/test_calendar.py:742: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded calendar from homeassistant.components.calendar
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.loader:Loaded caldav from homeassistant.components.caldav
INFO:homeassistant.setup:Setting up calendar
INFO:homeassistant.components.calendar:Setting up caldav.calendar
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
WARNING:homeassistant.components.caldav.coordinator:Skipped event with missing 'vevent' property
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
CRITICAL:root:A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
------------------------------ Captured log call -------------------------------
2017-11-27 12:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded calendar from homeassistant.components.calendar
2017-11-27 12:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded http from homeassistant.components.http
2017-11-27 12:30:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2017-11-27 12:30:00.000 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2017-11-27 12:30:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded caldav from homeassistant.components.caldav
2017-11-27 12:30:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2017-11-27 12:30:00.000 INFO     MainThread homeassistant.components.calendar:entity_platform.py:367 Setting up caldav.calendar
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 WARNING  MainThread homeassistant.components.caldav.coordinator:coordinator.py:112 Skipped event with missing 'vevent' property
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
2017-11-27 12:30:00.000 CRITICAL MainThread root:calendarobjectresource.py:1098 A vobject instance has been requested, but the vobject library is not installed (vobject is no longer an official dependency in 2.0)
=========================== short test summary info ============================
FAILED tests/components/caldav/test_calendar.py::test_ongoing_event[UTC] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_just_ended_event[UTC] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_ongoing_event_different_tz[UTC] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_ongoing_floating_event_returned[UTC] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_ongoing_event_with_offset[UTC] - AssertionError: assert {'friendly_na...ached': False} == {'all_day': F...Ex...
FAILED tests/components/caldav/test_calendar.py::test_matching_filter[UTC-config0] - AssertionError: assert {'friendly_na...ached': False} == {'all_day': F...Ex...
FAILED tests/components/caldav/test_calendar.py::test_matching_filter_real_regexp[UTC-config0] - AssertionError: assert {'friendly_na...ached': False} == {'all_day': F...Ex...
FAILED tests/components/caldav/test_calendar.py::test_all_day_event[UTC-target_datetime0] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_all_day_event[America/New_York-target_datetime1] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_all_day_event[Asia/Baghdad-target_datetime2] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_all_day_event[UTC-target_datetime3] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_all_day_event[America/New_York-target_datetime4] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_all_day_event[Asia/Baghdad-target_datetime5] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_all_day_event[UTC-target_datetime6] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_all_day_event[America/New_York-target_datetime7] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_all_day_event[Asia/Baghdad-target_datetime8] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_event_rrule[UTC] - AssertionError: assert {'friendly_na...ached': False} == {'all_day': F...Ex...
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_ongoing[UTC] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_duration[UTC] - AssertionError: assert {'friendly_na...ached': False} == {'all_day': F...Ex...
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_duration_ongoing[UTC] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_endless[UTC] - AssertionError: assert {'friendly_na...ached': False} == {'all_day': F...Ex...
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_all_day_early[UTC-target_datetime0] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_all_day_early[America/New_York-target_datetime1] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_all_day_early[Asia/Baghdad-target_datetime2] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_all_day_early[UTC-target_datetime3] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_all_day_early[America/New_York-target_datetime4] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_all_day_early[Asia/Baghdad-target_datetime5] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_all_day_early[UTC-target_datetime6] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_all_day_early[America/New_York-target_datetime7] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_all_day_early[Asia/Baghdad-target_datetime8] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_hourly_on_first[UTC] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_event_rrule_hourly_on_last[UTC] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_calendar.py::test_get_events - assert 0 == 18
FAILED tests/components/caldav/test_calendar.py::test_get_events_custom_calendars[config0] - AssertionError: assert [] == [{'descriptio...': None, ...}]
FAILED tests/components/caldav/test_calendar.py::test_setup_config_entry[UTC] - AssertionError: assert 'off' == 'on'
FAILED tests/components/caldav/test_todo.py::test_todo_list_state[needs_action] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_todo_list_state[no_status] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_todo_list_state[all] - AssertionError: assert '0' == '2'
FAILED tests/components/caldav/test_todo.py::test_add_item[summary] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_add_item[due_date] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_add_item[due_datetime] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_add_item[description] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_update_item[rename] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_update_item[status_needs_action] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_update_item[status_completed] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_update_item[rename_status] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_update_item[due_date] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_update_item[due_datetime] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_update_item[clear_due_date] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_update_item[description] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_update_item[clear_description] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_update_item_failure - AssertionError: Regex pattern did not match.
FAILED tests/components/caldav/test_todo.py::test_update_item_lookup_failure[DAVError-CalDAV lookup error] - AssertionError: Regex pattern did not match.
FAILED tests/components/caldav/test_todo.py::test_update_item_lookup_failure[NotFoundError-Could not find] - AssertionError: Regex pattern did not match.
FAILED tests/components/caldav/test_todo.py::test_remove_item[none] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_remove_item[item1-only] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_remove_item[item2-only] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_remove_item[both-items] - AssertionError: assert '0' == '1'
FAILED tests/components/caldav/test_todo.py::test_remove_item_lookup_failure[todos0-DAVError-CalDAV lookup error] - AssertionError: Regex pattern did not match.
FAILED tests/components/caldav/test_todo.py::test_remove_item_lookup_failure[todos1-NotFoundError-Could not find] - AssertionError: Regex pattern did not match.
FAILED tests/components/caldav/test_todo.py::test_remove_item_failure - AssertionError: Regex pattern did not match.
FAILED tests/components/caldav/test_todo.py::test_remove_item_not_found - AssertionError: Regex pattern did not match.
FAILED tests/components/caldav/test_todo.py::test_subscribe - assert []
================= 63 failed, 37 passed, 1804 warnings in 9.76s =================
```
