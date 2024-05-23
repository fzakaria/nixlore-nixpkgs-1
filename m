From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_Netbox_3.7.4_=E2=86=92_4.0?=
Date: Thu, 23 May 2024 08:57:11 +0000
Message-ID: <310219.c2126585718@nixpkgs.nixlore.dev>
In-Reply-To: <310219@nixpkgs.nixlore.dev>
References: <310219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310219#issuecomment-2126585718
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With with some (hacky) overlays I have managed to make netbox 4.0 run. Basically, here are the changes I made.

Django 5 and `pytz`:
* I'm overriding django to django 5.0 globally, as I'm trying to use GeneratedField. This further requires the following changes
  * `django-filter`: Add `pytz` to `nativeCheckInputs`.
  * `django-timezone-field`: Remove `pytz` from `propagatedBuildInputs`.
  * `djangorestframework`: Remove `pytz` from `.propagatedBuildInputs`. Add `inflection` to `nativeCheckInputs`.

Updated packages:
  * `django-mptt`: Updated to `0.16`, use `hatchling` build system and add `model-bakery`.
  * `strawberry-graphql`
  * `asgiref`

New packages:
  * `django-htmx`
  * `django-choices-field`
  * `strawberry-graphql-django`

Netbox itself
  * Add `strawberry-graphql-django`, `django-htmx` and `nh3` to `propagatedBuildInputs`.

Not sure if I have enough time to contribute all of them, but if possible I will give it a try.
