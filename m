From: "bahmrockk" <bahmrockk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Settings/layout is re-ordered when building which causes the frontend to behave different than expected.
Date: Sun, 23 Jun 2024 07:23:32 +0000
Message-ID: <321803.c2184770600@nixpkgs.nixlore.dev>
In-Reply-To: <321803@nixpkgs.nixlore.dev>
References: <321803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321803#issuecomment-2184770600
X-GitHub-Login: bahmrockk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit more trial and error I realized that Homepage accepts lists instead of mappings as well.

For anyone stumbling across this. This is the formatting for lists: 
```layout = 
      [
        {  Media = {}; }
      ....
     ]
```

re/ this report: I suggest to simply expand the options documentation for settings by adding an example, analogue to the one in services.

To have a working suggestion in the room:
Example:
```
{
   theme = "dark";
  layout = [
    { 
       Section B = { }; 
     }
     { 
        Section A = 
          {
            header = "false";
          };
     }
   }; 
  ] ;
}
```

I hope this example conveys my suggestion well enough!
